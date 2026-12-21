# Lane ZI progress (wip/z-items) — items and engravings: the text the player reads = what the code does (round Z)

Worktree `<S>/cb/wt_items` (branch `wip/z-items`, base `origin/wip/z` 3a01dad1e). Scratch `<S>/cb/items_work` (`runit.sh` = copy
the simulator out of the datapack and run the suite, `attr.py` = commands per tick per function, `perf_xform.py` = the one-off
script that wrote the gate, `ph2/` = a copy of the perf harness, `run_all*.txt` = suite outputs). Tree before the round for
comparisons: `<S>/cb/items_base/roguelike` (git archive of `origin/wip/z`). Pack copy `<S>/rp_items` (from `<S>/rp_rel6`; not
changed: this lane touches no pack file). Contract: `z_brief.md` section 0, section 1, lane ZI in section 2.

## Steps
- [x] 1 read every item (95) and every engraving (24): def text, `items.md` / `engravings.md`, hooks, effect functions, constants
- [x] 2 the test `tools/dev/sim/it/` (the real hooks in the simulator) — the table of step 1 as checks
- [x] 3 fixes of what the text and the code disagreed on (table below)
- [x] 4 per-tick cost of the item hooks: measured, the sleep gate, measured again, the same trace
- [x] 5 `lvup/**`, `ench/**`, `bal/**` read (nothing to change)
- [x] 6 gates on the final tree, pushed, the report

## Where an item's text lives, and what compares it now
| text | source | compared by |
|---|---|---|
| in-game tooltip | `items/<rarity>/<id>/def` (`abilities` with number placeholders `{tk:{c:"#constant",…}}`), built by `items/build_display` at the item's enhancement stage | the reference of every check below |
| `items.md` | hand-written, the ★★★ text | T1-T3: equal to the tooltip at ★★★, line for line, all 95 items; heading counts |
| `engravings.md` | hand-written | T4-T5: equal to the tier text `engravings/register` shows, all 24; E1: every number of a tier text = the constant the code uses |
| `README.md` 6 / 12 / 12-1 | hand-written, the lead merges it | read by hand: the lines that are stale are listed under "README lines for the lead" |
| stat lines ("공격력 +15%") | def `stats`, scaled by the stage | T7: the tooltip's stat numbers = what `items/equip_scan` adds to the player, stages 0-3 (360 item stages) |

## Text against code: every disagreement found
| id | what the player is told | what the code did | changed | why that side |
|---|---|---|---|---|
| `talisman` 치유의 부적 | 「원소전투 스킬에 맞은 적에게 한동안 부적이 붙는다」 (the def, `items.md`) | `items/proc/talisman`: the mark was put on by every damage instance with `#skillDmg tmp` 1 = elemental skill **and elemental burst** (`char/dmg_calc` sets it for both, README 3 line 1148) | **code**: the three mark lines now also need `unless score #burstDmg tmp = #now tmp` (the burst marker `items/hook/burst_dmg` sets, the one `bal/src/hit` reads) | no suite or table pins "burst also marks"; other texts name the burst when they mean it (engraving 연계: 「원소전투 스킬·원소폭발 피해」). Brief rule: unpinned -> the code is wrong. One line each to revert if the lead prefers the wider trigger (then the text needs 「·원소폭발」) |
| `demonomicon` 데모노미콘, with engraving `coop` 협동 | 협동 (2) 「아이템 효과로 주는 피해 +25%」, (4) 「아이템 효과로 적을 맞히면 5초 동안 공격력이 15% 증가한다」 | the three magics (`demono_pillar` / `demono_tentacle` / `demono_fireball` through `demono_dmg`) did not set the item-effect marker `#sub itv 1`: 협동 gave the magic nothing and its hits did not start the 5 s buff. Every other damaging item sets it (D2: 95 items) | **code**: `demono_dmg` sets `#sub itv 1`, the three magic functions set it back to 0 after their hits | README 6 line 1598 (the common frame of item damage: `#sub itv 1` … `#sub itv 0`) and the text; measured: with 협동 at 2 the magic deals +25 % and a skill hit is unchanged (E3-E5); without 협동 the magic deals what it did before |
| `demonomicon`, with engravings `tide` 해류 / `vajra` 금강 | (4) 「캐릭터가 주는 피해에 최대 체력의 3% / 방어력의 20%가 더해진다. (아이템 효과와 반응 피해는 제외)」 | same cause: the magic was not marked, so the flat amount was added to every magic hit | **code** (the same two edits) | the text excludes item effects; E6: the flat amount is added to a skill hit and not to the magic |

No other disagreement of value, unit, trigger, target, duration, cooldown or stacking was found: the hard-coded numbers of the
tooltips (`favChance` 60, `huntMax` 10, `thiefGold` 1, `gringCost` 20, `kirionNeed` 150, `forbNeed` 250, `wispFuse` 30,
`nurseBol` 20, `cgGain` 20, `cgMax` 60, 화무십일홍's 4 / 5 / 60 / 50 / 4 / 50, `salonCost` 2, `oathBurst` 2, `oathBasic` 10,
`hoodHp` 50) equal their constants, and every other number is a placeholder that prints the constant the code reads (S1, S5).

## Other findings
| id | file | what was wrong | evidence | fix | verified by |
|---|---|---|---|---|---|
| F1 | `items/proc/night_fire`, `doll_hit`, `case_hit1`, `case_hit2`, `sakura_hit1`, `sakura_hit2`, `sakura_hit3`, `salon_hit` | the shot trail from the summoned thing to its target (`items/fx/shot`) was never drawn: the function took the helper tag `rlk_abt` from `@e[tag=rlk_hit]` one line **before** the target was tagged `rlk_hit`, so the trail was aimed at nothing (`facing entity` of an empty selector = the command does not run). Damage was not affected | the file order; in the simulator the trail's loop counter `#bi eng` stays 0 on the base tree and counts on this tree | the target line moved up, before the `rlk_abt` line (5 items: 밤하늘의 별, 재봉 인형, 루미두스 향수함, 살생앵, 살롱의 초대장) | S4 (static: target tagged before the trail, every caller of `items/fx/shot`); B: the state differs from the base tree only in `#bi eng` for these five. **Only a person in the game can see the trail itself** |
| F2 | `items/hook/tick_player`, `tick_world` | per-tick cost (below) | measured | the sleep gate (below) | G, B, `$` |
| F4 | `items/proc/jelly_tick`, `doll_tick`, `sakura_tick`, `ring_tick`, `skandha_hit`, `wisp_tick` | the header comment named an old number (4 %, 70, 25 / 35 / 45, 35, 40, 70) while the code reads a constant with another value | the constants in `items/tune/b*` | comment only: the number replaced by the constant's name | - |
| F3 | `items/register` | a world updated in mid-run from a tree without the gate would carry running timers the gate does not know | by construction | `items/hook/wake_all` (called on load): the gate is raised to the longest running timer; `items/hook/ie_adopt`: item entities of the old tree get the common tag | S6m, S6n |

Reported only (not changed):
- 침식 `erode` (5) 「원소 반응을 일으킨 적이 8초간 받는 피해 +20%」: `engravings/on_apply` returns for transformative reaction damage
  (`#tfm tmp` 1) before the line, so reaction damage itself is not raised. The text does not say either way (해류 / 금강 say
  「반응 피해는 제외」 in words). A design question, not changed.
- Summoned things outlive the item: a placed 살생앵 tree (40 s), a 까마귀 깃 that has not burst yet (its attack buff starts
  when it bursts) keep working after the item is sold. They end on their own timers; the stats, sidebar lines and the tick go
  back (D3). Looks intended (the same for every summon); not changed.
- 22 of the 95 items have no effect constant (stat-only items, 동전 주머니, the two sealed items): an enhancement raises only
  their stats (T7 confirms it does); `ench/tip` says 「효과량이 늘고, 지속 시간이 길어지고, 재사용 대기가 짧아집니다」 for every item.
- `engravings/tick`: 33 commands a tick, two of them inventory scans with a component test (line 3 `unless items entity @s
  inventory.7 …`, line 5 `clear @s *[custom_data~{rlk_engi:1b}] 0`), every tick, to notice an engraving item dragged out of its
  slot. They could run on the inventory event (`invDirty`), but the simulator has no cursor slot, so "the same behaviour" cannot
  be shown there; not changed.
- `items/stat_light` (61 commands a tick on average: all stats recomputed every 2 ticks) reads inputs of every lane; not changed.
- `lvup/**` (the pick screen), `ench/**` (the enchant screen): their texts carry three numbers (최대 ★★★, 별 +1, the reroll's
  free first roll then `#pkRerollDice` dice) and the code agrees. `bal/**` is generated by `tools/build_balance.py` and pinned by
  `bal/tests/test_bal.py` (117 / 117 on this tree); no item or engraving text talks about the balance gauge.

## The sleep gate of the item tick (F2)
Before: `items/hook/tick_player` ran its whole body every tick for every player state: 60 timer lines
(`execute if score <timer> matches 1.. run scoreboard players remove …`), their end lines and sidebar lines — 183 commands a tick
with no item at all, 189 with 18 items (measured on the base tree); `items/hook/tick_world` ran 21 entity selectors a tick with
no item entity alive.

Now:
- `#itAw itv` is an upper bound of every item timer. Every line that starts a timer is preceded by a wake line
  `scoreboard players operation #itAw itv > <the duration it starts with>` (67 lines in `items/hook/**`, `items/proc/**`,
  `items/equip_scan`, `items/tune/apply`); the flags that are handled on the next tick wake it for 2 ticks.
- `items/hook/tick_full` = the old body; its first line counts `#itAw` down, so a timer is never larger than `#itAw`.
- `items/hook/tick_player` = the gate: awake (`#itAw` >= 1, or 생명선's marker exists) -> `tick_full`; asleep -> only the lines
  that do something without a running timer (five sidebars of held items, 악요의 눈 following the body, 생명의 호리병's
  interval, 서리달의 은잔's end line, 화무십일홍's own tick), in the order they have in `tick_full`.
- `items/hook/tick_world`: every item entity carries the common tag `rlk_ie` (23 summon lines); the function returns after one
  selector when none exists.
- On load `items/register` wakes the tick, raises the gate to any running timer (`wake_all`) and tags old entities (`ie_adopt`).

Rule for new items (README 6 should say it; test S6 enforces it): **a new timer in `tick_full` needs the wake line before every
line that starts it and one line in `items/hook/wake_all`; a new entity kind in `tick_world` needs `rlk_ie` in its summon and one
line in `items/hook/ie_adopt`.**

### Same behaviour
- G (in the suite): every item alone (95 fights of 300-1 700 ticks: basic attacks, skill, burst, seven elements, a kill, being
  hit, a dash, healing, a life contract, the item sold in mid-effect, bought back, a run reset in mid-effect, the enhancement
  stage changed) and two loadouts of 18 and 9 items: the gated tree and the same tree with the gates forced open give the same
  state at every tick (every score, storage `rlk:pinv`, every entity with tags, position and scores).
- B (`--base`): the same fights on the tree before the round: the same state at every tick, minus `#itAw`, the gourd's new
  scratch register `#gourdW` and the tag `rlk_ie`. The fights the effect fixes change are named in the test: the five shot-trail
  items are compared without the trail's loop counter `#bi eng` (`BASE_IGNORE`) and are otherwise equal; `talisman` and the
  9-item loadout that holds it differ from the burst hit on (`BASE_DIFF`), as intended.
- The perf harness' own tool `perf_harness/pequiv.py <base> <this tree>`: 10 scenarios, 78 checkpoints, the only difference is
  the new score `#itAw itv`.

### Commands per tick, before -> after
| scenario (simulator) | before | after |
|---|---|---|
| `items/hook/tick_player`, idle, no item (before = this tree with the gates forced open: the old body + the count-down line) | 184.0 | 16.6 |
| `items/hook/tick_player`, idle, 18 items ★★★ | 192.3 | 56.4 |
| `items/hook/tick_world`, no item entity | 21.0 | 2.0 |
| player tick + world hooks, idle, no item (HUD stubbed) | 647.6 | 461.2 |
| the same, 3 items | 656.8 | 470.4 |
| the same, 18 items | 706.6 | 551.7 |
| perf harness `pmeas.py` (whole player tick), 3 items, idle / combat churn | 641 / 646 | 475 / 479 |
| perf harness, 18 items ★★★, idle / combat churn | 689 / 693 | 556 / 560 |
| perf harness, one inventory pass (sort + scan), 18 items | 5 444 | 5 445 (the wake line) |
| scripted fight on the base tree -> this tree (HUD stubbed), one item (mean of 95 fights) | 624 | 507 |
| scripted fight, 18 items | 811 | 798 |
| scripted fight, 9 items | 718 | 708 |

The saving is largest when nothing is going on (27 % of the player tick's commands with no item) and small in a fight with many
items (the timers are running, the tick is awake). These are command counts in the simulator; the real tick time was not
measured (nobody can run the client, and the server has no player).

## The test: `tools/dev/sim/it/`
`lib/mcsim.py` (the interpreter, unchanged copy of the perf harness'), `lib/psim.py` (the harness' simulator; macro numbers
without a type suffix), `lib/itsim.py` (function tags, game time, `execute facing` / `rotated`, a log of every `combat/apply`,
heal, shield, life contract and energy call with the function that caused it), `lib/drive.py` (one player, enemies and the
game's entry points: `rlk:load`, `player/tick`, `combat/find_immediate`, `char/cast_skill`, `char/burst_go`, `char/dmg_calc` +
`items/hook/burst_dmg` + `combat/apply_reset` + `char/after_hit`, `player/take_damage`, `player/heal`, the dash hooks,
`items/give`, `items/enh_add`), `tests/test_items.py`.

    SIM=<S>/cb/zi_sim; rm -rf $SIM; cp -a roguelike/tools/dev/sim $SIM        (README of sim, section 1: run from a copy)
    cd $SIM/it/tests && python3 test_items.py <roguelike dir> [-j N] [--only id,id] [--base <roguelike dir of the base tree>]

About 12 minutes with 4 workers on a free machine (20 with `--base`). Sections (the file's head has the full list):
T text mirrors and stat lines · S static rules (placeholders are constants the code reads; every score read is written; no
negative literal; the shot trail order; seconds are tick constants; the gate rules S6a-S6n) · E engravings (60 rows of text
number = constant; the item-effect marker with 협동 / 해류 / 금강 through the real `combat/apply`) · D per item: D1 every
「<능력치>의 N%」 number of the tooltip is a value the item's code produced in the fight (63 numbers over the 95 single-item fights, asserted; 24 of 26 again in the loadout fights, not asserted), D2 item damage carries
the item-effect marker, D3 after the item leaves: no sidebar line, no entity, stats back, the tick asleep, D4 no interpreter
error · G / B the gate (above) · `$` the commands-per-tick figures.

What it does not cover: effects with no 「<능력치>의 N%」 number (cooldown cuts, speed, energy, gold) are covered only by the
static rules (the constant printed is the constant read; the read score is written somewhere), not by a measured outcome;
particles and sounds are not modelled; the cursor slot of the inventory is not modelled.

## Gates on the final tree
| gate | result |
|---|---|
| regeneration (the order of z_brief section 1), three full passes | exit 0 each; after every pass the tree holds no change outside this lane's hand-written files, and the pack hash is `28943ee2289998ae44cdd71a67080e570e98ed2c` = `<S>/rp_rel6` (a fourth pass was cut off by a time limit in the middle of `build_player_rig`; the two passes after it are complete and clean) |
| `python3 tools/check_mboss_pack.py` | 0 problem(s) |
| `loadcheck.sh … zi_fin` (the real 26.3 server) | `0 function load failure(s)`, the log has `Done (` |
| `python3 -I tools/dev/rplint.py <S>/rp_items` | 0 problem(s) |
| `python3 -I tools/dev/atlas_px.py <S>/rp_items` | 13 109 184 px (13.109 M <= 13.2 M) |
| `diff -rq <S>/rp_rel6 <S>/rp_items` | no difference: no pack file changed |
| `it/tests/test_items.py <dp> --base <base tree>` | 594 / 594 |
| `hr/tests/test_hwamu.py` (calls `items/hook/tick_player`, pins the sword's hook lines) | 283 / 283 (1 group skipped as before: it needs PLAN.md / the saved wiki page) |
| `hr/tests/ident_hr.py` (new allow group `round Z ZI …`) | all checks passed |
| `hr/tests/test_cam.py <dp> ident` (D1 reads the round Z groups) | passed; the other sections of test_cam were not run (nothing of theirs changed) |
| `bal/tests/test_bal.py` | 117 / 117 |
| `plan/combat/perf_harness/test_lag.py`, `test_consts.py` | PASS, PASS |
| `perf_harness/pequiv.py <base> <this tree>` | 78 checkpoints: the only difference is the new score `#itAw itv` (the tool prints FAIL for any difference) |
| `check_refs.py`, `check_macro.py`, `mb/lint_mc.py items engravings lvup ench` | the same findings as on the base tree (none in this lane's new lines) |

Not run: the boss / view / motion suites of the hr and cb lists (z_brief: they apply to `boss/scarlet`, `mboss/cam`, `player/`,
`view/`, `char/motion`, none of which this lane touched).

## README lines for the lead (this lane does not edit `README.md`)
- 3 (constants table) line 1059: `#kirionNeed` … `300` -> `150`; line 1060: `#forbNeed` … `500` -> `250` (the tooltips, `items.md`
  and `load` say 150 / 250).
- 3 line 1148: 「스킬 피해는 `#skillDmg tmp` = 1 로 들어갑니다」 — add that a burst's damage carries it too and is told apart by
  `#burstDmg tmp` = this tick's game time (`items/hook/burst_dmg`), which `items/proc/talisman` now reads.
- 6 line 1617: 「94개 아이템」 -> 95 (the registry holds 95 items and 7 characters; `items.md`'s headings add up to 95).
- 6 (after line 1628, the hook list): the gate. 「`tick_player` 는 문(`#itAw itv`)이고 본문은 `tick_full` 이다. 타이머를 시작하는
  줄 앞에는 `scoreboard players operation #itAw itv > <시작 값>` 을, `items/hook/wake_all` 에는 그 타이머 한 줄을 넣는다.
  `tick_world` 가 도는 소환물은 공통 태그 `rlk_ie` 를 달고 `items/hook/ie_adopt` 에 한 줄. 시험 `tools/dev/sim/it` S6 이
  지킨다.」
- 12 line 1801: 「지금은 등록된 각인이 없고 표시 틀만 있습니다 … (효과는 아직 없음)」 is from before the engravings existed; 24
  are registered with effects (12-1).
- 12-1 table line 1819: `emblem` (2) 「원소 충전 효율 +20%」 -> 「+35%」 (`#es_emblem2` 35, `engravings.md`, the in-game text).
- 12-1 table: rows missing for `pact` 계약 — (2) 생명의 계약이 있는 동안 공격력 +18% · (4) 생명의 계약이 해소되면 8초간 주는
  피해 +25% — and `fullmoon` 만월 — (2) 달 반응 피해 +15% · (4) 달 반응이 일어나면 8초간 원소 마스터리 +80.
- `tools/dev/sim/README.md` section 3: one row for the new suite `it/tests/test_items.py` (run line above).

## Requests to other lanes
- ZE, `player/reset_stacks` (139 lines): it does not reset `@s pdT`, `@s pdStack`, `@s eyeCd`, `@s favCd`, `@s kirionFxT`.
  Harmless today (the first two are cleared by the "not held" lines of the item tick, the rest run out within seconds), listed
  for completeness.
- ZE, `player/tick` lines 34-36: the forced inventory pass every 200 ticks (`manageTick`) costs 5 445 commands with 18 items
  (one tick in 200); it is the fallback of the event-driven pass. Not an item fault; a number for the engine lane.
- Simulator owners: `perf_harness/psim.py` (and the copies in other suites) ignores `function #tag`, so the harness measures
  without the enhancement tables (`#rlk:tune_tables`); macro numbers are substituted with a type suffix (`~-6.7d`); `tp … facing`
  and `execute facing` / `rotated ~ 0` are not interpreted. The copies under `it/lib` have these four fixed (`itsim.py`, `psim.py`).

## What only a person in the game can check
- The shot trails of 밤하늘의 별, 재봉 인형, 루미두스 향수함, 살생앵 and 살롱의 초대장 are now drawn from the thing to its
  target (a line of coloured dust and a muzzle puff): that it looks right and is not too much with three trees firing.
- 치유의 부적: a burst alone no longer marks enemies; the skill does.
- 데모노미콘 with 협동 at 2 / 4: the magic hits harder and starts the attack buff; with 해류 / 금강 at 4 it no longer gets
  the flat amount.
- The sidebar lines of items (counts, stacks, remaining pages) appear and disappear as before; nothing lingers after a sale.
- The real tick time (`/tick query`, the debug chart) with no item and with a full inventory.

## Not done
- No change to `engravings/tick`'s two inventory scans or to `items/stat_light` (above: no way to show the same behaviour).
- `README.md` is not edited (lead).
