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
| `90_boot.lua` | the sliced boot: `__vm.Yy(__vm, __trinity_pool)` under a frame budget |

`10_vm` filenames are `e<index>_<key>.lua`, zero-padded, so a plain filename
sort is the original constructor order. Each file is `__vm.key = <value>` or
`__vm[n] = <value>` with the value copied verbatim from the build.

### The boot, and why it is not four lines

The pool is one synchronous call. Left alone it owns the client's only thread
for minutes, which is the freeze. `90_boot.lua` rebinds the 22 buffer functions
the interpreter reaches through `__vm` and wraps each in a counter plus a clock
check; when a slice runs out it waits a frame and continues. Same buffer, same
order, same result.

The slice starts at 6 ms and doubles every 10 s up to 33 ms, so the first
seconds — when a stall reads as a crash — stay smooth, and a long decode still
finishes in minutes rather than tens of minutes.

| knob | default | effect |
|---|---|---|
| `__TRINITY_SLICE` | `0.006` | starting seconds of work per frame |
| `__TRINITY_NO_YIELD` | unset | run the pool flat, the pre-fix behaviour |
| `__TRINITY_QUIET` | unset | suppress the two `warn` lines |
| `__TRINITY_POOL` | set by the boot | `{slices, rebound, state, elapsed}` |

Measured headless: 3,000,000 buffer operations take 22.9 s sliced against 23.4 s
flat — the clock checks cost about 2%. The slicing itself is free when the wait
is a no-op and costs one frame per slice in a client.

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

---

## The theme

The whole interface is one file: `10_vm/e217_108.lua`. Change it and every
window, row, toggle, slider, dropdown, notification and settings page follows,
because `[91]` builds all of them through this library and never sets a colour
of its own except the status HUD.

Palette, matched to `preview/trinity_ui.html`:

| token | value | used for |
|---|---|---|
| window | `#181A20` | root frame |
| header | `#1E2128` | title strip |
| header gradient | `#262A33 → #1C1E25` | strip fill |
| row | `#262930` | every setting row, tab base |
| control | `#30343D` | dropdown, input, search bar |
| stroke | `#383D48` | 1 px borders and section rules |
| accent | `#4096FF` | selection, slider fill, header mark, active-tab bar |
| accent gradient | `#5AA8FF → #286ED2` | selected tab, buttons |
| knob | `#EBEEF5` | toggle thumb |
| track | `#464B56` | toggle off-state |
| warn | `#F5A524` | notification icon |

Every surface gets `UICorner` radius 8 at the point of creation, so new widgets
are rounded without touching their call sites. Rows are 85 % of the content
width, controls are pinned to the right at 84.5 %, and the selected tab carries
a 3 px accent bar — the same structure as the reference.

Retheming is `src/../_tools/theme_ui*.py`. Those scripts are exact-match: a
missing anchor aborts the run instead of half-applying, which is what keeps a
120 KB decompiled file safe to edit.

### What was verified

The library was booted headless against a real instance model
(`decomp/harness/stub_instance.lua`: parents, children, property signals,
instant tweens) and the resulting tree dumped:

```
[E] rows=25 corners=102 tabs=2 lib errors=0
[U] /proxy/Frame                          bg=#181A20  t=0.02
[U] /proxy/Frame/Top                      bg=#1E2128  t=0.00
[U] /proxy/Frame/Top/Color/Mark           bg=#4096FF  t=0.00
[U] /proxy/Frame/SideButtons/Tab Farming/Main      bg=#4096FF  t=0.00
[U] /proxy/Frame/SideButtons/Tab Farming/Main/Bar  bg=#4096FF  t=0.00
[U] /proxy/Frame/SideButtons/Tab Player/Main       bg=#262930  t=0.00
[U] /proxy/Frame/SideButtons/Tab Player/Main/Bar   bg=#4096FF  t=1.00
[U] .../Select Method Farm/Main          bg=#262930  t=0.04
[U] .../Ignore Attack Katakuri/Main/Switch bg=#464B56 t=0.00
[U] .../Webhook URL/Main/Field            bg=#30343D  t=0.04
```

25 themed surfaces, 102 corners, selection accent on the active tab only, zero
errors from the library. `preview/trinity_ui.html` is the same palette and
metric set rendered for a browser.

