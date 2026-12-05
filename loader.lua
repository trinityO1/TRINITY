-- TRINITY loader / diagnostic
--
-- One job: run the hub, and if it does not run, say exactly which stage failed
-- and why. Every stage prints. Nothing is hidden behind warn(), because several
-- executors send warn() to a console the player never opens.
--
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/trinityO1/TRINITY/main/loader.lua"))()
--
-- Set TRINITY_LOCAL to a path to load a file off disk instead of the network:
--   getgenv().TRINITY_LOCAL = "TRINITY.lua"

local URL      = "https://raw.githubusercontent.com/trinityO1/TRINITY/main/TRINITY.lua"
local MIN_SIZE = 1500000   -- below this the download is truncated, not the hub
local QUIET_AFTER = 8      -- seconds to wait for the window before reporting

local genv = (type(getgenv) == "function" and getgenv()) or _G

local function say(...)
    local parts = {}
    for i = 1, select("#", ...) do
        parts[i] = tostring((select(i, ...)))
    end
    local line = "[TRINITY] " .. table.concat(parts, " ")
    pcall(function() print(line) end)
    pcall(function() warn(line) end)
end

local function stop(stage, detail)
    say("STOP at " .. stage .. ": " .. tostring(detail))
    return nil
end

say("------------------------------------------------------------")
say("loader start")

-- 1. environment ------------------------------------------------------------
local executor = "unknown"
pcall(function()
    if type(identifyexecutor) == "function" then
        local name, ver = identifyexecutor()
        executor = tostring(name) .. " " .. tostring(ver)
    end
end)
say("executor :", executor)
say("buffer   :", type(buffer), " loadstring:", type(loadstring),
    " gethui:", type(gethui), " request:", type(request),
    " writefile:", type(writefile))

if type(buffer) ~= "table" then
    stop("environment", "no `buffer` library. The hub decodes a 400 KB pool with it and cannot start without it. Use Solara, Delta or Wave.")
    return
end

-- 2. source ----------------------------------------------------------------
local source, how

local localPath = genv.TRINITY_LOCAL
if type(localPath) == "string" and localPath ~= "" then
    if type(readfile) ~= "function" then
        stop("source", "TRINITY_LOCAL is set but this executor has no readfile")
        return
    end
    local okRead, data = pcall(readfile, localPath)
    if okRead and type(data) == "string" then
        source, how = data, "file " .. localPath
    end
end

if not source then
    if type(game) ~= "table" and type(game) ~= "userdata" then
        stop("source", "no `game` global - this is not running inside Roblox")
        return
    end
    local okGet, data = pcall(function() return game:HttpGet(URL) end)
    if not okGet or type(data) ~= "string" then
        stop("download", tostring(data))
        return
    end
    source, how = data, "HttpGet"
end

say("source   :", how, "bytes:", #source)
if #source < MIN_SIZE then
    stop("download", string.format(
        "got %d bytes, expected at least %d. The file was truncated in transit - run the loader again, or download TRINITY.lua and set TRINITY_LOCAL to it.",
        #source, MIN_SIZE))
    return
end
if source:sub(1, 20):find("-- 00_head", 1, true) == nil and source:sub(1, 200):find("TRINITY", 1, true) == nil then
    stop("download", "the body does not start like TRINITY.lua - a proxy or error page was served instead. First 80 bytes: " .. source:sub(1, 80))
    return
end

-- 3. compile ---------------------------------------------------------------
local loader = loadstring or load
if type(loader) ~= "function" then
    stop("compile", "no loadstring/load. Paste TRINITY.lua straight into the executor instead.")
    return
end

local chunk, perr = loader(source, "=TRINITY")
if type(chunk) ~= "function" then
    stop("compile", tostring(perr))
    return
end
say("compile  : ok")

-- Watchdog. If this keeps printing while the hub runs, the main thread is
-- alive and the load is progressing - slow is not frozen. If it goes silent,
-- the main thread is genuinely blocked, and the last tick names the stage.
local finished = false
if type(task) == "table" and type(task.spawn) == "function" then
    pcall(function()
        task.spawn(function()
            local t0 = os.clock()
            local lastSlices, still = -1, 0
            while not finished do
                pcall(function() task.wait(2) end)
                local st = genv.__TRINITY_POOL
                local s = tonumber(st and st.slices) or 0
                if s == lastSlices then still = still + 1 else still = 0 end
                lastSlices = s
                say(string.format("tick     : %5.1fs  state=%s  slices=%d  idle=%ds",
                    os.clock() - t0, tostring(st and st.state), s, still * 2))
                if still == 15 then
                    say("tick     : no progress for 30s - main thread is blocked here")
                end
            end
        end)
    end)
end

-- 4. run -------------------------------------------------------------------
-- pcall, so a payload error is reported here instead of vanishing into the
-- executor's error log.
local okRun, rerr = pcall(chunk)
finished = true
if not okRun then
    stop("run", tostring(rerr))
    return
end
say("run      : returned without error")

-- 5. did the window appear -------------------------------------------------
local function countGuis()
    local root
    pcall(function() root = gethui and gethui() or game:GetService("CoreGui") end)
    if not root then return -1, {} end
    local okKids, kids = pcall(function() return root:GetChildren() end)
    if not okKids or type(kids) ~= "table" then return -1, {} end
    local names = {}
    for _, g in ipairs(kids) do
        local okA, isGui = pcall(function() return g:IsA("ScreenGui") end)
        if okA and isGui then
            names[#names + 1] = tostring(g.Name) .. "(enabled=" .. tostring(g.Enabled) .. ")"
        end
    end
    return #names, names
end

local waited, n = 0, 0
while waited < QUIET_AFTER do
    pcall(function() task.wait(0.5) end)
    waited = waited + 0.5
    n = countGuis()
    if n > 0 then break end
end

local _, names = countGuis()
say("window   :", n, "ScreenGui(s) after " .. string.format("%.1f", waited) .. "s")
for _, nm in ipairs(names) do say("           ", nm) end

-- 6. the hub's own report --------------------------------------------------
local state = genv.__TRINITY_POOL
if type(state) == "table" then
    say("pool     : state=", tostring(state.state), " slices=", tostring(state.slices),
        " elapsed=", tostring(state.elapsed))
    if state.refused then say("pool cut :", tostring(state.refused), "yield refusals recovered") end
    if state.err then say("pool err :", tostring(state.err)) end
    if state.reason then say("pool why :", tostring(state.reason)) end
    if state.noslice then
        say("note     : slicing switched off mid-load - the pool finished flat, so the first boot may take longer than usual")
    end
else
    say("pool     : no __TRINITY_POOL - the boot section never ran")
end

if type(isfile) == "function" and type(readfile) == "function" then
    local path = "ChilliLibrary/SAE_LoadErrors.txt"
    local okF, has = pcall(isfile, path)
    if okF and has then
        local okR, txt = pcall(readfile, path)
        if okR and type(txt) == "string" and #txt > 0 then
            say("step errors in " .. path .. ":")
            for line in tostring(txt):gmatch("[^\r\n]+") do say("  ", line) end
        end
    end
end

say("------------------------------------------------------------")
if n > 0 then
    say("done - the hub is up. If the window is not on screen, press the executor's toggle key or check for a second monitor.")
elseif type(state) == "table" and state.state == "error" then
    say("done - the pool failed, error above.")
else
    say("done - but no window. Send this whole log back.")
end
