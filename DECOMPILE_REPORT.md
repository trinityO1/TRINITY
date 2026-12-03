# TRINITY — decompile report

Everything below was measured, not assumed. Two artefacts come out of it:

* `src/` — the build cut into 297 editable files (234 table entries, 53 hub
  steps, prelude, pool, boot), assembled and re-verified by `src/build.ps1`.
* `decomp/harness/` — the headless rig used to prove each claim.

## 1. File shape

`TRINITY.lua`, 1,851,906 bytes, 46,103 lines:

| lines | what |
|---|---|
| 1–277 | banner + gate prelude + rebrand |
| 279–306 | base64 decoder (`__b64decode`) |
| 308 | `local __POOL_B64 = "…"` — 400,209 chars |
| 310 | `__trinity_pool = buffer.fromstring(__b64decode(__POOL_B64))` |
| 311–46098 | `local __vm = setmetatable({ … }, { })` — one constructor, 234 entries |
| 45999–46102 | `local __entry = __vm.Yy(__vm, __trinity_pool)`, then `__entry()` |

The pool decodes to 300,141 bytes, Shannon entropy 7.999 bits/byte — encrypted,
not raw bytecode.

## 2. The table is the hub, not a generic VM

234 entries. Sorted by size:

| entry | chars | role |
|---|---|---|
| `[91]` | 977,621 | the hub: services, UI tree, 53-step loader, feature modules |
| `[8]` | 211,435 | first-stage boot; the only entry the pool calls repeatedly (15× in 3M ops) |
| `[108]` | 120,640 | UI library; ends `return u`, exposes `Window`, `Notify`, `TopPick`, `CreateCanvas`, `CreateToggle`… |
| `[13]` | 42,747 | second-stage hub chrome |
| rest | < 6 kB each | opcode handlers (`s Py cu r Z w Xu T Q Yy Hy ay Iy py iy ty Ly my`) and builtin aliases (`[120]=setmetatable`, `[67]=buffer.readu32`, `[118]=table.pack`, `[43]=unpack`, `[59]=setfenv`, `[106]=string.pack`) |

`Yy` is the pool interpreter's dispatch loop. It reads a state number and hands
off to `Hy` / `ay` / `Iy` / `py` / `iy` / `ty` / `Py` / `Ly` / `my`, each of
which returns the next state.

## 3. The hub shell boots on its own

No pool, no `Yy`, three lines:

```lua
local lib = __vm[108](__vm)()()
local hub = __vm[91](__vm)
hub({ lib }, nil)()
```

Headless result: **994 instances in 0.01 s** — `ScreenGui`, `Frame`,
`TextButton`, `ScrollingFrame`, `UIListLayout`, `UIGradient`, `UIStroke`,
`UIAspectRatioConstraint`, `TextBox`, `UIScale`. The window is real.

So the shell is not entangled with the interpreter. It takes a UI library and a
module table and runs.

## 4. The one thing the pool supplies

`Jy` is the module binder, called eleven times from inside the hub's steps:

```lua
Jy = function(I, L, u, j, D, m, z)
    local g, X = D[L], D[u]      -- D = module table, passed in by the caller
    L, u = X[-2]                 -- record: constants / upvalue slots / count
    ...
    m = g(I[43](X, 1, X[0]))     -- unpack(X, 1, X[0]) -> the module
    if z then I[59](m, z) end    -- setfenv
    return m
end
```

Call sites: `(1,2) (3,4) (5,6) (7,8) (9,10) (11,12) (13,14) (15,16) (17,18)
(19,20) (21,22)` — eleven modules, keys 1–22. `D` is `[91]`'s second argument,
and `[91]` is invoked by the pool. That is the whole dependency: the pool is a
launcher plus eleven module records.

Stubbing `Jy` to return permissive stand-ins proves the rest of the shell is
healthy — the hub then runs **20,000 scheduler resumes without error and builds
1,831 instances**, only ever asking for modules `(1,2)`, `(17,18)`, `(19,20)`.

## 5. The freeze

The pool interpreter is not a loader that finishes quickly. Measured under
`luau.exe` with a permissive DataModel:

* 1,000,000 buffer ops → 4,784 VM dispatches (`Hy=1360 ty=1442 my=984 ay=528
  Py=340 Ly=107 iy=11 Vy=6 uy=3 Iy=2 py=1`). Roughly 200 buffer operations per
  VM instruction — each step re-decodes.
* 25,000,000 buffer ops in 202 s, `[91]` never reached.
* 80,000,000 buffer ops: still running, `[91]` never reached. The budget error is
  swallowed by the payload's own `pcall`, so the run does not stop.

`__entry()` is one synchronous call with no yield inside it. In a Roblox client
that is a multi-minute CPU burn on the main thread before the scheduler can
breathe — exactly "it instantly freezes the game and app". The shell would open
in 10 ms if it were reached.

It does finish. A live client ran it to completion; it just took the whole
client with it while it did.

### 5a. The fix that shipped

`90_boot.lua` slices the pool instead of running it flat. Every buffer call the
interpreter makes arrives through `__vm[n]` — 22 aliases — so each of those gets
a counter and a clock check, and when the slice is spent it waits one frame and
carries on from the same place. Measured facts that shaped it:

| question | measurement |
|---|---|
| how many buffer aliases does the dispatch loop use? | 22 of the 26 in the table |
| does the pool run inside its own coroutines? | no — one `coroutine.wrap` call, entered once, returns immediately; everything else is on the caller's thread |
| does `coroutine.resume` ever appear? | 0 calls in 2,000,000 buffer ops |
| cost of the guard | 23.4 s → 22.9 s for 3,000,000 ops, ~0 |
| slices per 3,000,000 ops at 6 ms | 2,315 |

Because the payload never leaves the calling thread, the slice is a plain
`task.wait()` on a thread started with `task.spawn`. The sentinel/trampoline
path stays in the file for the case where a future pool does wrap real work, and
is never taken today.

The slice grows: 6 ms doubling every 10 s, capped at 33 ms. Smooth while the
user is deciding whether it crashed, fast once they have decided it did not.

## 6. What is decompiled and what is not

Decompiled, editable, byte-verbatim:

* gate prelude and rebrand (`00_head.lua`)
* base64 decoder and pool binding (`01`, `02`, `03`)
* all 234 table entries (`10_vm/`, one file each)
* the hub's 53 loader steps (`40_hub_steps/`, 926,396 of `[91]`'s 977,718 chars)
* the UI library (`10_vm/e217_108.lua`, 120,640 chars)
* boot (`90_boot.lua`)

Not decompiled:

* the 300,141-byte pool, and through it the eleven `Jy` module records.

Those eleven records are the only remaining opaque object. Everything above
`Jy` is source; everything below it is encrypted pool. `Jy` is the exact
boundary, at `10_vm/e107_91.lua` source line 41706.

## 7. The tree is verified

| check | result |
|---|---|
| `src/build.ps1` assembly | 240 parts → 1,879,751 B |
| `luau-compile --only-parse` | exit 0 |
| `luau-compile --binary` | exit 0, 1,962,107 B bytecode |
| headless boot of the assembled tree | 994 instances, identical to the original |
| same terminal point as the original | yes — `Jy` with a nil module table |
| sliced boot, 3,000,000 ops | 22.9 s vs 23.4 s flat, 2,315 slices, 24 aliases rebound |
| pool threads | 1 `coroutine.wrap`, 0 `coroutine.resume` |

The assembled tree is behaviour-identical to `TRINITY.lua`.

## 8. Bugs found and fixed

Every fix below was reproduced headlessly first, applied to `src/`, reassembled,
and re-run. The output lines are the harness before and after.

### 8a. `Window` with no `Game`

```
before  lib.Window({ Title = "TRINITY" })
        attempt to concatenate string with nil
after   builds; Game defaults to "Unknown"
```

`dirP = "ChilliLibrary/Games/" .. ru.Game` was unguarded. The hub always passes
`Game`; a caller reusing the library does not. One-line crash on first call.

### 8b. Slider with a missing or zero-width range

```
before  Slider("NoMax", 0, nil, 5)   Value=0  Min=0  Max=0    (5 ignored)
        Slider("Same", 10, 10, 10)   Value=10 Min=10 Max=10   (cannot move)
after   Slider("NoMax", 0, nil, 5)   Value=5  Min=0  Max=5
        Slider("Same", 10, 10, 10)   Value=10 Min=10 Max=11
```

`math.clamp(value, min, nil)` and a `0/0` fill made the control dead with no
error. The range is normalised before anything reads it.

### 8c. `Window:Finish` dies when the Float toolbar is absent

```
before  lib.errs[1]  attempt to index nil with 'Value'
after   lib.errs     0
```

`Finish` reads `m.sizeOpt`, which only exists once `Float()` has run. The read
is inside the finish chain, so everything after it — first-tab select,
`gui.Enabled = true`, `Show` on launch — never runs. The window is built and
never opens, with nothing shown to the user. Both that read and `m.Tabs[1]`
are guarded.

### 8d. After a teleport the hub reloaded the upstream Chilli

The queued reload was a literal:

```
loadstring(game:HttpGet("…/tienkhanh1/spicy/main/Chilli.lua"))()
```

A TRINITY user who used a hop feature landed in the next server running the
original Chilli hub: two hubs, one ScreenGui, shared keybinds, one config
folder. The URL now points at TRINITY's own `TRINITY.lua`, and the fetch is
inside a `pcall` so a dead CDN leaves the player without a hub rather than an
error on the teleport thread.

### 8e. Harness: `UDim2.fromScale` returned a proxy, and Workspace had no methods

Also not payload bugs, but they produced false failures. Functions written
inside `stub_instance.lua`'s table constructor resolved `UDim2` through the
sandbox env instead of the local, so `fromScale` returned a proxy and
`Window:Show` died on `.X.Scale`. Declared first, assigned after. Workspace was
a bare table, so `workspace:FindFirstChild` and `GetServerTimeNow` threw and two
loader steps died. With both fixed the hub boots with **0 caught step errors**
across all 53 steps.


## 9. Bug sweep, post-fix

| suite | checks | result |
|---|---|---|
| widget construction | 16 | pass |
| edge inputs (nil, empty, out-of-range, duplicate names) | 21 | pass |
| widget behaviour (`Set` coercion, clamping, multi-select) | 23 | pass |
| interface (collapse, search, tab switch, notify burst) | 13 | pass |
| config (encode, save, list, load, apply, defaults) | 17 | pass |
| `lib.errs` across all of the above | — | 0 |

The config suite runs against an in-memory filesystem and a real JSON
implementation, so save/load is proven on data, not on a no-op stub.


