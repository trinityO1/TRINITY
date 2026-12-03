-- 01_b64.lua - base64 decoder for the constant pool (lines 279-306)
local __b64chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local __b64map = {}
for __i = 1, 64 do
    __b64map[__b64chars:byte(__i)] = __i - 1
end

local function __b64decode(s)
    local out = {}
    local n = #s
    local i = 1
    while i <= n do
        local c1, c2, c3, c4 = s:byte(i), s:byte(i + 1), s:byte(i + 2), s:byte(i + 3)
        local v1 = __b64map[c1] or 0
        local v2 = __b64map[c2] or 0
        local v3 = (c3 and __b64map[c3]) or 0
        local v4 = (c4 and __b64map[c4]) or 0
        local v = v1 * 262144 + v2 * 4096 + v3 * 64 + v4
        out[#out + 1] = string.char(math.floor(v / 65536) % 256)
        if c3 and c3 ~= 61 then
            out[#out + 1] = string.char(math.floor(v / 256) % 256)
        end
        if c4 and c4 ~= 61 then
            out[#out + 1] = string.char(v % 256)
        end
        i = i + 4
    end
    return table.concat(out)
end
