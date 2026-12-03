# TRINITY — source tree

The shipped `TRINITY.lua` is a single 46k-line chunk: a gate prelude, a base64
constant pool, and one `local __vm = setmetatable({ ... }, { })` constructor
holding 234 entries. Nothing in it can be edited while it is one file. This tree
is that file cut at every entry boundary, so each part is an ordinary Lua file.

Build it back with:

```
powershell -File build.ps1 -Verify
```

That assembles `..\build\TRINITY.lua`, parses it, and compiles it to bytecode.
The assembled chunk is behaviour-identical to the original: booted headless, it
constructs the same 994 GUI instances and stops at the same place.

---

## Assembly order

| file | what it is |
|---|---|
| `00_head.lua` | banner and gate prelude (source lines 1–277) |
| `01_b64.lua` | base64 decoder for the pool |
| `02_pool.lua` | the pool itself, one 400,209-char base64 string |
| `03_pool_bind.lua` | `__trinity_pool = buffer.fromstring(__b64decode(__POOL_B64))` |
| `04_vm_table.lua` | `local __vm = setmetatable({ }, { })` |
| `10_vm/e000…e233` | one file per table entry, in constructor order |
| `90_boot.lua` | `__entry = __vm.Yy(__vm, __trinity_pool)` and the call |

`10_vm` filenames are `e<index>_<key>.lua`, zero-padded, so a plain filename
sort is the original constructor order. Each file is `__vm.key = <value>` or
`__vm[n] = <value>` with the value copied verbatim from the build.

`40_hub_steps/` is a read-only split of `10_vm/e107_91.lua` at its 53
`S("name#n", function() … end)` boundaries. Those files are complete statements
lifted out of the hub, not standalone chunks — they close over the hub's `D`
and `fu` tables — but they cover 926,396 of the entry's 977,718 chars and are
where you actually work. `10_vm/e107_91.lua` stays the assembled original.

---

## What the 234 entries actually are

`__vm` is not a generic Lua VM. It is the hub's runtime, and three entries carry
almost all of it:

| entry | size | what it is |
|---|---|---|
| `[91]` | 977,621 chars / 33,147 lines | **the hub.** Services, UI construction, the 53-step loader, every feature module |
| `[8]` | 211,435 chars | first-stage boot; the only entry the pool calls 15 times in the first 3M opcodes |
| `[108]` | 120,640 chars | **the UI library.** Returns a table with `Window`, `Notify`, `TopPick`, `CreateCanvas`, `CreateToggle`… |
| `[13]` | 42,747 chars | second-stage hub chrome |

Everything else is either a VM opcode handler (`s`, `Py`, `cu`, `r`, `Z`, `w`,
`Xu`, `T`, `Q`, `Yy`, `Hy`, `ay`, `Iy`, `py`, `iy`, `ty`, `Ly`, `my` …), a
builtin alias (`[120]=setmetatable`, `[67]=buffer.readu32`, `[118]=table.pack`,
`[43]=unpack`, `[59]=setfenv`, `[106]=string.pack`), or a small helper such as
`Jy`.

`Yy` is the pool interpreter's dispatch loop: it reads a state number and hands
off to `Hy` / `ay` / `Iy` / `py` / `iy` / `ty` / `Py` / `Ly` / `my`, which each
return the next state. That is why a headless run shows millions of
`readu8`/`readu16`/`writeu32` calls and almost no GUI work — it is chewing
through encrypted bytecode one decode step at a time.

---

## The two readable halves, and how they boot

Both halves are ordinary Lua and boot with no pool at all:

```lua
local lib = __vm[108](__vm)()()   -- UI library table (Window is a function)
local hub = __vm[91](__vm)        -- -> function(u, j)
hub({ lib }, nil)()               -- runs the hub
```

Booted that way, headless, the hub builds its whole interface — 994 instances:
`ScreenGui`, `Frame`, `TextButton`, `ScrollingFrame`, `UIListLayout`,
`UIGradient`, `UIStroke`, `UIAspectRatioConstraint`, `TextBox`, `UIScale` — in
about 10 ms.

It then stops at `Jy`, the module binder:

```lua
Jy = function(I, L, u, j, D, m, z)
    local g, X = D[L], D[u]       -- D is the module table handed in
    L, u = X[-2]                  -- X carries its own constant/upvalue record
    ...
    m = g(I[43](X, 1, X[0]))      -- unpack(X, 1, X[0]) -> the module itself
    ...
    return m
```

`Jy` is called eleven times, `Jy(1,2,…)` through `Jy(21,22,…)`, and every call
passes the same `D` — the module table that `[91]` receives as its second
argument. That table is built by the pool, not by the shell. So:

* the hub shell, the UI library, the loader and every feature module body are
  decompiled and editable here;
* the eleven modules the shell *instantiates* through `Jy` are still pool
  bytecode;
* the pool is a launcher plus those eleven records.

That is the exact edge of what has been recovered. Anything above `Jy` is
readable source; anything below it is the encrypted pool.

---

## The hub's own module list

`[91]` registers its work with `S("name#n", function() … end)`, each wrapped in
`xpcall` with a load-progress tick (`ChilliHubLoadStep`, 48 steps,
`ChilliLibrary/SAE_LoadPart.txt`). `HUB_STEPS.md` lists all 53 of them with
their source line, which is the fastest way into `e107_91.lua`.

Order: `00_core` → `02_admin` → `05_swap` → `10_steal` → `12_hud` → `14_pred`
→ `15_hop` → `20_farm` (×8) → `21_eggs` → `22_prio` → `31_bloom` → `34_star`
→ `35_stage` → `36_admin` → `37_banjo` → `38_world` → `39_sky` → `40_esp`
→ `41_move` → `42_combat` → `43_alien` → `44_tundra` → `47_farmhud` → `49_lang`
→ `50_system` (×5) → `52_finder` → `53_promo` → `56_shrine` → `57_fake`
→ `58_promo` → `90_run`.

---

## Names

The identifiers are the obfuscator's: `D[n]` are service and helper slots that
the hub fills at the top of `[91]` (`D[1]` LocalPlayer, `D[20]` shared state,
`D[28]` `Vector3.new`, `D[61]` `RunService`, …). The mapping is set in one
block near the start of `e107_91.lua` and is stable for the whole file. Entry
keys are single letters because they were single letters in the build; renaming
them is safe as long as `__vm.key` and the `I:key(` call sites change together.
