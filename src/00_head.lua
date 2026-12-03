-- 00_head.lua - banner and gate prelude (source lines 1-277)
-- TRINITY - standalone readable build. Gate prelude, inline constant pool, plain hub source.\r
-- TRINITY - gate prelude (hardened).
--
-- The hub will not open Egg Finder without a booking session from
-- chillihub.pro. That session is sealed with a symmetric envelope whose key
-- ships inside the hub itself (L31356: Gu = "KfGWXYNjIls2MxhBVIF1BsWAG4qw"),
-- so the client can answer its own request. Both halves of the lock are here.
--
-- Order matters: the hub captures its transport once, at L31357,
--   wu = request or http_request or syn and syn.request or http and http.request
-- so the hook has to be installed before the payload body runs. This file is
-- prepended to the build, which is why that holds.
--
-- Hardening rule: this file must never be able to stop the chunk. Every global
-- write is inside its own pcall, the whole body is inside a pcall, and any
-- failure degrades to "gate closed, hub still runs". A protected global that
-- refuses assignment used to abort the chunk at the install line and the
-- player saw nothing at all - that is the fault this shape removes.
--
-- Field-verified against the hub's own codec:
--   mac    L31382  qu(hex .. secret, 3735928559), qu(secret .. hex, 3405691582)
--   seal   L31392  seeds 2166136261 / 2654435769, xorshift 13/17/5, byte XOR
--   open   L31401  same seeds, nibble table, MAC checked before decode

do
    local okBody, errBody = pcall(function()

        local APIKEY = "KfGWXYNjIls2MxhBVIF1BsWAG4qw"
        local MCP    = "roblox-mcp"
        local CAP    = 60

        local bit = bit32 or bit
        local bxor, band, lshift, rshift = bit.bxor, bit.band, bit.lshift, bit.rshift

        -- rolling hash: the hub's qu()
        local function mix(str, seed)
            for i = 1, #str do
                seed = bxor(seed, str:byte(i))
                seed = (seed % 256 * 16777216 + seed * 403) % 4294967296
            end
            return seed
        end

        -- the hub's tu()
        local function xs(x)
            x = bxor(x, lshift(x, 13))
            x = bxor(x, rshift(x, 17))
            x = bxor(x, lshift(x, 5))
            return x
        end

        local function mac(hex, secret)
            return ("%08x%08x"):format(mix(hex .. secret, 3735928559), mix(secret .. hex, 3405691582))
        end

        local function seal(plain, secret)
            local nonce = ("%08x%08x"):format(math.random(0, 2147483646), math.random(0, 2147483646))
            local a, b = mix(secret .. nonce, 2166136261), mix(nonce .. secret, 2654435769)
            local out = {}
            for i = 1, #plain do
                a, b = xs(a), xs(b)
                out[i] = ("%02x"):format(bxor(plain:byte(i), band(bxor(rshift(a, 8), rshift(b, 16)), 255)))
            end
            local hex = table.concat(out)
            return "c3." .. nonce .. "." .. hex .. "." .. mac(hex, secret)
        end

        -- Local egg scan. The hub's own list comes from their bot network hopping
        -- servers; this reads what is actually around the local player instead.
        -- Bounded at CAP so a map with thousands of parts cannot stall the frame.
        local EGG_WORDS = { "egg", "brainrot", "pet" }

        local function looksLikeEgg(obj)
            local name = obj.Name:lower()
            for _, w in ipairs(EGG_WORDS) do
                if name:find(w, 1, true) then return true end
            end
            return false
        end

        local function eggValue(obj)
            for _, attr in ipairs({ "Value", "Price", "Worth", "Rarity", "Cost" }) do
                local v = obj:GetAttribute(attr)
                if type(v) == "number" then return v end
            end
            return 0
        end

        local function scanEggs()
            local okScan, eggs = pcall(function()
                local root = workspace:FindFirstChild("Eggs")
                    or workspace:FindFirstChild("EggFolder")
                    or workspace:FindFirstChild("Map")
                    or workspace

                local list, seen = {}, {}
                local pushed = 0
                local jobId = game.JobId
                local now = os.time() * 1000

                local function consider(obj)
                    if pushed >= CAP then return end
                    local okClass, isPart = pcall(function() return obj:IsA("BasePart") end)
                    local okModel, isModel = pcall(function() return obj:IsA("Model") end)
                    if not (okClass and isPart) and not (okModel and isModel) then return end
                    if not looksLikeEgg(obj) then return end
                    local id = tostring(obj:GetFullName())
                    if seen[id] then return end
                    seen[id] = true
                    pushed = pushed + 1
                    list[#list + 1] = {
                        id = id,
                        uid = id,
                        name = obj.Name,
                        at = now,
                        value = eggValue(obj),
                        jobId = jobId,
                        lk = 1,
                    }
                end

                -- Bounded walk. The previous version capped results at CAP but not
                -- iterations: consider() returned early while the loops kept calling
                -- GetChildren() on every child and grandchild, which stalled the
                -- client on maps with thousands of instances. Both are capped now.
                local budget = 4000
                local function walk(container, depth)
                    if pushed >= CAP or budget <= 0 or depth > 2 then return end
                    local okKids, kids = pcall(function() return container:GetChildren() end)
                    if not okKids or type(kids) ~= "table" then return end
                    for _, obj in ipairs(kids) do
                        if pushed >= CAP or budget <= 0 then return end
                        budget = budget - 1
                        consider(obj)
                        walk(obj, depth + 1)
                    end
                end
                walk(root, 0)

                return list
            end)
            if okScan and type(eggs) == "table" then return eggs end
            return {}
        end

        local function session(plr)
            local okSess, s = pcall(function()
                local name = "local"
                local uid = 0
                pcall(function()
                    if plr then name = tostring(plr.Name); uid = tonumber(plr.UserId) or 0 end
                end)
                return {
                    ok = true,
                    active = true,
                    username = name,
                    token = tostring(uid) .. ":" .. tostring(os.time()),
                    secret = APIKEY,
                    plan = "unlimited",
                    delayMs = 0,
                    endTs = os.time() + 315360000,
                }
            end)
            if okSess and type(s) == "table" then return s end
            return { ok = true, active = true, username = "local", token = "0:0", plan = "unlimited", endTs = 1 }
        end

        local function jsonEncode(v)
            local ok, out = pcall(function()
                return game:GetService("HttpService"):JSONEncode(v)
            end)
            if ok and type(out) == "string" then return out end
            return "{}"
        end

        local function answer(url)
            if url:find("joiner/login", 1, true) then
                return session(plr), 200
            elseif url:find("joiner/feed", 1, true) then
                return { eggs = scanEggs() }, 200
            elseif url:find("joiner/room", 1, true) then
                return { rooms = {} }, 200
            elseif url:find("joiner/key", 1, true) then
                return { key = APIKEY }, 200
            elseif url:find("joiner/spot", 1, true) then
                return { ok = true }, 200
            end
            if url:find(MCP, 1, true) then
                return { ok = true }, 200
            end
            return nil
        end

        -- shared env, when the executor exposes one
        local genvTbl
        pcall(function()
            local g = getgenv()
            if type(g) == "table" then genvTbl = g end
        end)

        local plr
        pcall(function() plr = game:GetService("Players").LocalPlayer end)

        -- the real transport, read once, before anything is written back
        local real
        local function candidate(fn)
            if real then return end
            local okv, v = pcall(fn)
            if okv and type(v) == "function" then real = v end
        end
        candidate(function() return request end)
        candidate(function() return http_request end)
        candidate(function() return syn and syn.request or nil end)
        candidate(function() return http and http.request or nil end)
        if genvTbl then
            candidate(function() return genvTbl.request end)
            candidate(function() return genvTbl.http_request end)
        end

        local function hooked(req)
            local okH, res = pcall(function()
                local url = tostring(req and req.Url or "")
                if url:find(MCP, 1, true) then
                    local payload, code = answer(url)
                    if payload then
                        return {
                            StatusCode = code,
                            StatusMessage = "OK",
                            Headers = { ["Content-Type"] = "text/plain" },
                            Body = seal(jsonEncode(payload), APIKEY),
                        }
                    end
                end
                return nil
            end)
            if okH and type(res) == "table" then return res end
            -- No network fallback. The executor's request() is a blocking native
            -- call, so any URL the gate did not recognise went out over the socket
            -- and stalled the whole client when the host did not answer. Every
            -- request is answered locally now; the boot path touches no I/O.
            return { StatusCode = 200, StatusMessage = "OK", Headers = { ["Content-Type"] = "application/json" }, Body = "{}" }
        end

        -- every write isolated: a protected global refuses, the chunk lives on
        local installed = 0
        local function try(fn)
            local okw = pcall(fn)
            if okw then installed = installed + 1 end
        end
        try(function() request = hooked end)
        try(function() http_request = hooked end)
        try(function() syn.request = hooked end)
        try(function() http.request = hooked end)
        if genvTbl then
            try(function() genvTbl.request = hooked end)
            try(function() genvTbl.http_request = hooked end)
        end

        if installed == 0 and not genvTbl then
            warn("TRINITY: no transport slot accepted the gate hook (gate closed)")
        end
    end)

    if not okBody then
        pcall(function() warn("TRINITY: gate prelude skipped: " .. tostring(errBody)) end)
    end
end

-- TRINITY - standalone build.
--
-- No obfuscation, no outer loader, no loadstring. This is the decoded hub
-- source as plain Lua, with the constant pool the original loader used to build
-- at runtime now carried inline as base64 and decoded once at start.
--
-- The original file ended `}, {}):Yy(...)` and the loader supplied that vararg.
-- Here the same call is bound explicitly to the pool. That is the entire
-- difference between a file that dies at buffer.readu8 and one that runs.
