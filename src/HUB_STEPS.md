# Hub loader steps

`[91]` is the hub: it runs `S("name#n", function() ... end)` steps in
order, each one `xpcall`-wrapped with a load-progress tick. These are the
line numbers inside `10_vm/e107_91.lua`'s source range, so add the file's
header offset to jump to a module.

| # | step | source line |
|---|---|---|
| 1 | `00_core#1` | 7074 |
| 2 | `00_core#2` | 7173 |
| 3 | `02_admin#1` | 8040 |
| 4 | `05_swap#1` | 8337 |
| 5 | `10_steal#1` | 8480 |
| 6 | `10_steal#2` | 11531 |
| 7 | `12_hud#1` | 11902 |
| 8 | `14_pred#1` | 13290 |
| 9 | `15_hop#1` | 13452 |
| 10 | `20_farm#1` | 14121 |
| 11 | `20_farm#2` | 14390 |
| 12 | `20_farm#3` | 14511 |
| 13 | `20_farm#4` | 14557 |
| 14 | `20_farm#5` | 14872 |
| 15 | `20_farm#6` | 15402 |
| 16 | `20_farm#7` | 15526 |
| 17 | `20_farm#8` | 15755 |
| 18 | `21_eggs#1` | 15797 |
| 19 | `22_prio#1` | 16993 |
| 20 | `31_bloom#1` | 17594 |
| 21 | `31_bloom#2` | 18602 |
| 22 | `34_star#1` | 18986 |
| 23 | `35_stage#1` | 19313 |
| 24 | `36_admin#1` | 19403 |
| 25 | `37_banjo#1` | 20102 |
| 26 | `38_world#1` | 20461 |
| 27 | `39_sky#1` | 20848 |
| 28 | `40_esp#1` | 22079 |
| 29 | `40_esp#2` | 23090 |
| 30 | `41_move#1` | 23326 |
| 31 | `41_move#2` | 23704 |
| 32 | `42_combat#1` | 24122 |
| 33 | `43_alien#1` | 24614 |
| 34 | `44_tundra#1` | 26543 |
| 35 | `47_farmhud#1` | 28615 |
| 36 | `49_lang#1` | 29642 |
| 37 | `50_system#1` | 29949 |
| 38 | `50_system#2` | 30057 |
| 39 | `50_system#3` | 30456 |
| 40 | `50_system#4` | 31098 |
| 41 | `quickbar` | 31109 |
| 42 | `finderhud` | 31111 |
| 43 | `lang` | 31126 |
| 44 | `configtab` | 31129 |
| 45 | `float` | 31131 |
| 46 | `50_system#5` | 31133 |
| 47 | `52_finder#1` | 31502 |
| 48 | `53_promo#1` | 36192 |
| 49 | `53_promo#2` | 36253 |
| 50 | `56_shrine#1` | 36488 |
| 51 | `57_fake#1` | 38621 |
| 52 | `58_promo#1` | 38694 |
| 53 | `90_run#1` | 39181 |
