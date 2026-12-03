
-- 90_boot.lua - hand the table to the interpreter with the pool (lines 46099-46102)
--
-- The pool is one synchronous call that runs for minutes with no yield inside
-- it. That is the freeze: the client is single-threaded and nothing hands the
-- scheduler back, so the game cannot render until the interpreter finishes.
--
-- Measured: over 2,000,000 buffer operations the pool enters exactly one
-- coroutine (a single coroutine.wrap call) and never resumes anything else, so
-- the whole program runs inside it. Yielding on the outer thread therefore does
-- nothing; the yield has to happen inside that coroutine and be caught.
--
-- So each wrapped coroutine gets a trampoline: the guard yields a unique
-- sentinel table, the trampoline sees it, waits one frame, and resumes the same
-- coroutine. The pool never learns it was interrupted.
--
-- The slice grows. Early on it is small enough that the frame stays smooth,
-- because that is when a stall feels like a crash. If the pool is still going
-- after twenty seconds the slice doubles every ten seconds up to a cap, so a
-- long load finishes in minutes rather than an hour.
--
--   __TRINITY_SLICE = 0.006   -- starting seconds of work per frame
--   __TRINITY_NO_YIELD = true -- run the pool flat, the old behaviour
local __entry = __vm.Yy(__vm, __trinity_pool)
if type(__entry) ~= "function" then
    return
end

local __genv = (type(getgenv) == "function" and getgenv()) or _G
if not __genv then
    __entry()
    return
end
if __genv.__TRINITY_NO_YIELD then
    __entry()
    return
end

-- buffer is a Roblox library; on an executor that lacks it the pool cannot run
-- at all, so fail here rather than a thousand frames later.
if type(buffer) ~= "table" then
    __entry()
    return
end

-- Never hog more than about two frames, and never let a caller set a slice
-- longer than that: __TRINITY_SLICE = 5 would stall for five seconds before the
-- first check, which is the freeze again with extra steps.
local CAP = 0.033
local BASE = math.min(CAP, tonumber(__genv.__TRINITY_SLICE) or 0.006)
if BASE <= 0 then
    __entry()
    return
end
local GROW_EVERY = 10      -- seconds between doublings

local clock = os.clock
local yieldOnce =
    (type(task) == "table" and type(task.wait) == "function" and function() task.wait() end)
    or (type(wait) == "function" and function() wait(0) end)
    or function() end

local SENTINEL = {}        -- private, so the pool can never yield it by accident
local inside = 0           -- coroutine levels that a trampoline is driving
-- A trampoline can leave `inside` above zero if the payload errors out of it
-- (the error propagates past the decrement). So the sentinel is only ever
-- yielded away from this thread; on it, the plain frame wait is the only thing
-- that can be resumed.
local outerThread = coroutine.running()
local started = clock()
local state = { slices = 0, state = "starting", started = started, rebound = 0, base = BASE }
__genv.__TRINITY_POOL = state

-- Which buffer functions actually cost time. create/fromstring/tostring/len are
-- called once each and are cheap; the per-opcode traffic is all in these.
local HOT = {
    "readu8", "readu16", "readu32", "readi8", "readi16", "readi32",
    "readf32", "readf64", "readstring", "readbits",
    "writeu8", "writeu16", "writeu32", "writei8", "writei16", "writei32",
    "writef32", "writef64", "writestring", "writebits",
    "fill", "copy",
}

local counter, last = 0, clock()
local CHUNK = 256          -- clock() is not free; check it once per 256 calls

local function guard(fn)
    return function(...)
        counter = counter + 1
        if counter >= CHUNK then
            counter = 0
            local now = clock()
            local target = BASE
            local spent = now - started
            if spent > GROW_EVERY then
                target = math.min(CAP, BASE * 2 ^ math.floor(spent / GROW_EVERY))
            end
            if now - last >= target then
                last = now
                state.slices = state.slices + 1
                -- The pool runs on this thread (measured: its one coroutine is
                -- entered once and returns immediately), so the plain frame
                -- wait is what resumes it. The sentinel path exists only for
                -- the case where it ever does wrap real work.
                if inside > 0 and coroutine.running() ~= outerThread then
                    state.sent = (state.sent or 0) + 1
                    coroutine.yield(SENTINEL)
                else
                    state.plain = (state.plain or 0) + 1
                    yieldOnce()
                end
            end
        end
        return fn(...)
    end
end

local originals, wrapped = {}, {}
for _, name in ipairs(HOT) do
    local fn = buffer[name]
    if type(fn) == "function" then
        originals[name] = fn
        wrapped[name] = guard(fn)
    end
end

-- __vm is the interpreter's own state; every opcode handler reaches the buffer
-- through it, so rebinding here covers the whole dispatch loop.
local rebound = 0
for key, value in pairs(__vm) do
    if type(key) == "number" and type(value) == "function" then
        for name, fn in pairs(originals) do
            if value == fn then
                __vm[key] = wrapped[name]
                rebound = rebound + 1
                break
            end
        end
    end
end

-- coroutine is a readonly library in Luau, so it cannot be patched in place.
-- The pool binds both functions into __vm at construction time, and that is the
-- path its calls actually take.
local origResume, origWrap = coroutine.resume, coroutine.wrap

local function driveWrap(inner)
    return function(...)
        local prev = inside
        inside = prev + 1
        local a, b, c, d = inner(...)
        while a == SENTINEL do
            yieldOnce()
            a, b, c, d = inner()
        end
        inside = prev
        return a, b, c, d
    end
end

local newWrap = function(fn)
    return driveWrap(origWrap(fn))
end

local newResume = function(co, ...)
    local prev = inside
    inside = prev + 1
    local ok, a, b, c = origResume(co, ...)
    while ok == true and a == SENTINEL do
        yieldOnce()
        ok, a, b, c = origResume(co)
    end
    inside = prev
    return ok, a, b, c
end

for key, value in pairs(__vm) do
    if type(key) == "number" and type(value) == "function" then
        if value == origWrap then
            __vm[key] = newWrap
            rebound = rebound + 1
        elseif value == origResume then
            __vm[key] = newResume
            rebound = rebound + 1
        end
    end
end

state.rebound = rebound
state.state = "running"
if not __genv.__TRINITY_QUIET then
    -- one line so a long decode does not read as a hang; the window itself only
    -- opens after the pool hands over
    pcall(function() warn("[TRINITY] loading — client stays responsive") end)
end

-- task.spawn so the yields above are legal. Without it the slice cannot work:
-- the old fallback started a coroutine and resumed it once, which parked the
-- pool forever while the caller believed it was running. Run flat instead and
-- say so, because a frozen client is worse than a slow one.
local canSpawn = type(task) == "table" and type(task.spawn) == "function"
if not canSpawn then
    state.state = "flat"
    state.reason = "no task.spawn"
    __entry()
    state.state = "done"
    state.elapsed = clock() - started
    return
end

task.spawn(function()
    local ok, err = pcall(__entry)
    state.state = ok and "done" or "error"
    state.err = ok and nil or tostring(err)
    state.elapsed = clock() - started
    if not ok then
        warn("[TRINITY] pool failed: " .. tostring(err))
    elseif not __genv.__TRINITY_QUIET then
        pcall(function()
            warn(string.format("[TRINITY] loaded in %.1fs (%d slices)", state.elapsed, state.slices))
        end)
    end
end)
