
-- 90_boot.lua - hand the table to the interpreter with the pool (lines 46099-46102)
; local __entry = __vm.Yy(__vm, __trinity_pool)
if type(__entry) == "function" then
    __entry()
end
