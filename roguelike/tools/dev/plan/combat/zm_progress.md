# Round Z, lane ZM — the custom mobs' every-tick path (12-12, `wip/z-mobs`)

Started from lane ZE's head `e532d2825`. Scope: `data/rlk/function/cm/**` and its generators. Three commits, all pushed to
`origin wip/z-mobs`.

Marks used below: **[sim]** = measured or compared in ZE's offline simulator, **[server]** = seen on the real 26.3 server,
**[read]** = only read from the code, **[est]** = simulator counts multiplied by the unit costs of `z_prof.md` (an estimate, not a
measurement).

## 1. Result in one table

One mob of each kind, per tick, in a room of a run (6 mobs of the kind, 1 000 000 HP, the player clicks every 9 ticks, 160 ticks;
`tools/dev/sim/ze/zmobs.py prof`; same script on the starting tree and on this tree, same session). "all" = everything a mob adds
to the tick (engine + `cm/**`), "cm" = the `cm/**` functions only. [sim] for the counts, [est] for the µs.

| kind | mobs | all, µs [est] | `cm/**`, µs [est] | commands | whole-world `@e` scans | entities visited | mob NBT reads |
|---|---|---|---|---|---|---|---|
| sw | 6 | 650 → 514 (-21 %) | 440 → 305 (-31 %) | 227 → 220 | 22.3 → 7.6 | 7435 → 3546 | 3.13 → 1.13 |
| ar | 6 | 671 → 531 (-21 %) | 478 → 337 (-30 %) | 238 → 222 | 22.0 → 9.7 | 7955 → 4482 | 3.03 → 1.03 |
| fm | 6 | 653 → 520 (-20 %) | 446 → 312 (-30 %) | 242 → 229 | 22.4 → 10.2 | 7460 → 4185 | 3.04 → 1.04 |
| im | 6 | 682 → 544 (-20 %) | 480 → 341 (-29 %) | 261 → 248 | 21.7 → 9.4 | 8207 → 4639 | 3.03 → 1.03 |
| sh | 6 | 604 → 489 (-19 %) | 418 → 303 (-28 %) | 232 → 228 | 22.6 → 11.8 | 7082 → 4292 | 2.52 → 0.85 |
| cn | 1 | 1104 → 926 (-16 %) | 702 → 524 (-25 %) | 384 → 342 | 79.0 → 44.5 | 17807 → 10918 | 1.02 → 1.02 |
| ns | 6 | 533 → 477 (-11 %) | 322 → 265 (-18 %) | 216 → 211 | 20.4 → 8.6 | 6557 → 3621 | 1.05 → 1.05 |
| sl | 6 | 372 → 337 (-9 %) | 216 → 180 (-16 %) | 158 → 154 | 17.7 → 9.7 | 4752 → 2975 | 0.92 → 0.92 |
| ss | 21 | 365 → 332 (-9 %) | 219 → 185 (-16 %) | 164 → 162 | 9.7 → 4.0 | 3976 → 2101 | 1.05 → 1.05 |
| sp | 6 | 406 → 365 (-10 %) | 274 → 233 (-15 %) | 149 → 145 | 20.4 → 11.4 | 5732 → 3657 | 0.72 → 0.72 |
| dr | 6 | 472 → 430 (-9 %) | 301 → 260 (-14 %) | 178 → 175 | 20.4 → 11.3 | 6540 → 4286 | 0.88 → 0.88 |
| kr | 6 | 388 → 349 (-10 %) | 219 → 175 (-20 %) | 157 → 153 | 18.5 → 10.1 | 5153 → 3198 | 0.57 → 0.57 |
| nj | 6 | 506 → 449 (-11 %) | 318 → 260 (-18 %) | 197 → 192 | 21.7 → 10.4 | 7024 → 4016 | 0.91 → 0.91 |
| cc (+ its ci) | 6 | 1570 → 1361 (-13 %) | 975 → 765 (-22 %) | 567 → 563 | 65.1 → 38.9 | 28214 → 16274 | 4.23 → 4.23 |
| ci | 6 | 547 → 493 (-10 %) | 336 → 280 (-17 %) | 217 → 211 | 28.2 → 16.5 | 7316 → 4561 | 1.05 → 1.05 |
| fu | 6 | 257 → 226 (-12 %) | 141 → 111 (-21 %) | 103 → 98 | 15.5 → 8.6 | 3782 → 2339 | 0.56 → 0.56 |
| em | 6 | 525 → 478 (-9 %) | 359 → 311 (-13 %) | 177 → 173 | 21.4 → 11.2 | 6687 → 4175 | 1.58 → 1.58 |
| sb | 6 | 332 → 303 (-8 %) | 246 → 217 (-12 %) | 145 → 139 | 17.3 → 11.8 | 4340 → 3142 | 0.44 → 0.44 |
| cw | 6 | 451 → 411 (-9 %) | 280 → 242 (-14 %) | 177 → 174 | 19.7 → 11.2 | 6116 → 4026 | 0.88 → 0.88 |
| cs | 6 | 389 → 344 (-12 %) | 260 → 215 (-17 %) | 131 → 127 | 18.5 → 9.4 | 5884 → 3550 | 0.55 → 0.55 |
| rv | 6 | 812 → 733 (-10 %) | 596 → 515 (-14 %) | 273 → 267 | 36.2 → 22.0 | 12175 → 7975 | 1.54 → 1.54 |
| pc | 6 | 397 → 355 (-11 %) | 241 → 199 (-17 %) | 149 → 145 | 17.8 → 9.1 | 5464 → 3317 | 0.55 → 0.55 |

The "mobs" column is what the game's own test command placed (`rlk:cm/test`; one cannon found room, one `ss` call places several brains). The single cannon carries the whole room's fixed `cm/**` cost, so its row is not comparable with the others.
Ranked by cost before: cc (with its children) 1570, cn 1104, rv 812, im 682, ar 671, fm 653, sw 650, sh 604, ci 547, ns 533,
em 525, nj 506, dr 472, cw 451, sp 406, pc 397, cs 389, kr 388, sl 372, ss 365, sb 332, fu 257.

Whole tick, ZE's scenarios (`zprofile.py --only room`; chapter-1 mobs) [sim]:

| scenario | commands a tick | whole-world scans | entities visited | bounded selectors |
|---|---|---|---|---|
| room, no fight | 1104 → 1104 | 112 → 112 | 19295 → 19295 | 17 → 17 |
| room fight, the wave as spawned (5 mobs) | 2425 → 2362 | 236 → 164 | 61870 → 42100 | 16 → 60 |
| room fight 3 mobs | 2067 → 2021 | 221 → 171 | 52208 → 39850 | 13 → 40 |
| room fight 8 mobs | 3208 → 3111 | 272 → 185 | 85925 → 56300 | 23 → 85 |
| room fight 15 mobs | 4782 → 4644 | 343 → 205 | 143187 → 79953 | 39 → 164 |
| kills until the room is clear (15 mobs at 1 HP) + 30 ticks | 3755 → 3667 | 297 → 215 | 106230 → 74236 | 32 → 116 |

The number of NBT reads in these scenarios is unchanged (104.7 a tick with 15 mobs) but two reads per chapter-1 mob moved from the
husk (32.7 µs each on the server) to a marker (2.3 µs each). With the unit costs, 15 chapter-1 mobs save about 1.5 ms a tick
[est]: 138 scans × 3.8 µs + 30 reads × 30.4 µs + 138 commands. **No real-server timing was taken in this lane** (the server and
the lock were shared by three lanes at load 8; the brief makes it optional). The percentages above are therefore estimates.

## 2. Where a custom mob's tick went (before) [sim]

- Chapter-1 rigs (`cm/<k>/rig/tick`, 190–226 µs of ~650): the rig found its parts with whole-world selectors on the working tag
  (select by `cmId`, count, keep-alive mark over every `rlk_cmlink`, move, untag — about 5 a tick, more through the pose
  files), and read the husk's `Pos` twice a tick to split the position into block and fraction.
- `cm/clean` (once a tick, about 31 whole-world passes): two per kind for "rig without a brain" and "dying rig", although
  almost every tick there is nothing to clean.
- Chapter-2 / 3 rigs: the root part was already found within 6 blocks, but every later selector on the working tag was
  whole-world (5 a tick for a swarm mob; the elites selected by `cmId` over the whole world like chapter 1).
- `cm/sh/bar`: a text-display write every tick for every shield bearer (18 µs each on the server).
- `cm/tick` (34 commands a mob: the dispatch chain), `cm/world` (fixed: the lure, 12 scans) — left as they are (section 7).
- Cannon and vulture: `cm/aggro_force` every tick (a `data merge` on the mob and a `damage`), cannon also `cm/cn/stabilize`
  (a `data merge` on the mob every tick) — left as they are (section 6).

## 3. What changed

### 3.1 Chapter-1 rigs look for their parts near the brain (generator: `tools/cm_rig_near.mjs`)

New module used by `build_swordsman.mjs`, `build_casters_archer.mjs`, `build_shield.mjs`, `build_cannon.mjs` (their `fn` writer
passes every `<kind>/rig/tick|frozen|pose/*` file through `rigFile`). Outputs changed: `cm/{sw,ar,fm,im,sh}/rig/{tick,frozen}`,
`cm/cn/rig/tick`, every `cm/{sw,ar,fm,im,sh}/rig/pose/*`; new: `cm/{sw,ar,fm,im,sh}/rig/{near,far,pos_far}`, `cm/cn/rig/{near,far}`.

- `rig/near`: tags this brain's parts by `cmId` among the entities within 8 blocks and counts them. All there → done.
  Not all there (a part is missing, the brain was carried more than 8 blocks in one tick, `/reload`) → `rig/far`: the old
  whole-world select, count and rebuild, unchanged, and then the parts are put on the brain (the tick moves them there anyway).
- After that every selector on the working tag in the tick, the frozen tick and the pose files carries `distance=..8`.
- The keep-alive mark: the rig's own parts are marked through the working tag; the old whole-world line now only looks at linked
  things that are not rig parts (telegraph lines, held fireballs, the shield's bar).
- The two `Pos` reads come from the rig's anchor marker when it stands exactly on the brain (it does after every tick; checked
  with `distance=..0.000001`), else from the husk as before (`rig/pos_far`).
- The cannon does not always move its parts onto the brain, so only its select and its keep-alive mark changed.
- A tick that would use the working tag from a second place (`at @s` after a move, `positioned`) makes the generator stop with an
  error instead of writing a selector that measures from the wrong place.
- `build_swordsman.mjs`: its `cm/cancel` insert is skipped when the unconditional line is already there (the generator
  re-inserted a redundant line on every run; the tree is a fixed point of the generator again).

### 3.2 Chapter-2 / 3 rigs (generator: `tools/ch2mob/rig_near.py`, called at the end of `build_ch2_mobs.py` / `build_ch3_mobs.py`)

- Swarm rigs (ns sl ss sp dr / fu em cw): every later selector on `rlk_c2this` / `rlk_c3this` in `rig/tick`, `rig/check`,
  `rig/pose/*` and chapter 2's shared `cm/c2/rig_frozen` carries `distance=..7` (the root is found within 6 blocks, the other
  parts stand on the root).
- **The sand scorpling (sb) is left whole-world, and so is chapter 3's shared `cm/c3/rig_frozen`.** Its tick moves the parts
  from a second place after the brain has surfaced elsewhere in the same tick; a bounded selector lost the rig there (the trace
  caught it: parts left behind at tick 34). The generator detects this pattern and skips such a kind.
- Elite rigs (kr nj cc ci / cs rv pc): `rig/near` + `rig/far` as in chapter 1; `rig/tick`, `rig/face`, `rig/frozen`, `rig/pose/*`
  bounded to 8 blocks. New files `cm/<k>/rig/{near,far}`. The generator checks that `rig/face` moves every part in every state
  (otherwise it stops).

### 3.3 `cm/clean` (hand-written, shared with the chapter generators' patch lines; six lines added at the top)

1. `execute if score #btHold cb matches 1 run return 0` — see section 5, fault 1.
2. Idle path: while no linked thing is unmarked (and for 40 ticks after the last one was seen) the function only strips this
   tick's marks instead of making its ~31 whole-world passes. 40 ticks is longer than the longest death animation (28 ticks,
   the vulture), so a dying rig whose parts a live brain still marks also finishes. New scratch score `#cmClT tmp`.

### 3.4 `cm/sh/bar` (hand-written)

The bar's display is written only when its width changed (new objective `cmShW`, one line each in `load` and `uninstall`,
placed after `cmShM`).

### 3.5 Tools

- `tools/dev/sim/ze/zmobs.py` (new, uses ZE's `zsim` / `zworld` / `ztrace`): `prof <tree>` = the table of section 1 with the top
  functions per kind; `trace <tree A> <tree B>` = tick-for-tick state comparison per kind (4 mobs, the player clicks every
  5 ticks, at a quarter of the run one brain is carried 12 blocks in one tick, from the middle every mob is at 1 HP and dies).
- `tools/dev/sim/hr/tests/ident_hr.py`: allow group `round Z ZM (12-12): …`.

## 4. How "same result" was shown

| check | result |
|---|---|
| `zmobs.py trace <starting tree> <this tree>` — sw ar fm im sh cn, ns sl ss sp dr kr nj cc ci, fu em sb cw cs rv pc, three mixes; `--n 4 --ticks 200` | **equal**, 204 ticks each, all 25 runs [sim] |
| `ztrace.py <starting tree> <this tree> --scen room,elem` (ZE's run: room, door, wave, fights 3 / 8 / 15, kills; fight with every element) | **equal**, 1019 + 354 ticks; commands −2.9 % / −2.1 % [sim] |
| forced collapse (one tick in which `cm/world` does not run but `cm/clean` does: every rig dies with its brain alive), followed 70 ticks on both trees, 7 kinds | the same counts of linked / dying things at every sampled tick [sim] (counts only, not a full state hash) |

Left out of the comparison (`--skip '#cmClT:tmp,cmShW'`): the two bookkeeping scores this lane adds. Nothing else is skipped.

**The one intended difference** is fault 1 of section 5 (a held tick of the beat). The traces above contain no perfect parry or
perfect dodge, so they do not cover it; it is shown separately there.

What the simulator cannot show: the real client's interpolation of the displays. No display's NBT write was added, removed or
moved to another tick and no `tp` of a display was changed, so there is no reason for a visual change — but that is reasoning,
not an observation.

## 5. Wrong effects

1. **Fixed — every custom mob's rig fell apart at each perfect parry and perfect dodge.** [sim] `rlk:tick` skips `cm/world` in a
   tick the beat holds (`#btHold cb 1`; perfect parry: ticks 1–5 of the beat, perfect dodge: ticks 1 and 3) but still ran `cm/clean`. In such a tick
   no rig gets its keep-alive mark, so `cm/clean` treated every rig, telegraph line and held fireball as orphaned: death
   animation, removal ~14 ticks later, rebuild. Driven through the game's own `player/def/beat/start_p` with 5 mobs:
   starting tree 51 of 52 linked things dying from the first held tick, back to normal only 25 ticks later; this tree 0 dying
   throughout. Fix: `cm/clean` returns in a held tick. **Needs a look in the game** (section 9).
2. **Reported, not fixed — the same collapse when the body is gone.** [sim] `cm/world` returns early when no `rlk_body`
   exists, `cm/clean` still runs: all rigs collapse (seen in the 70-tick probe when the scripted player died). Not fixed
   because whether mobs should keep standing while the player is dead or between bodies is a design question, and the guard
   would sit on `rlk:tick` line 74 (ZE's file).
3. **Reported, not fixed — forced aggro on brains that have no AI.** [read] `cm/aggro` runs for the cannon and the vulture
   every tick; a NoAI brain never has a target, so every tick does `data merge {InvulnerableTime:0s}` and `damage @s 0 … by`
   the lure (52–56 µs a mob a tick [est]) and can never reach its aim. Skipping it changes the brain's vanilla hurt timers and
   its "last attacker", which the simulator does not model, so it was not touched.
4. **Reported — `build_mobs.mjs` rewrites the pack's `assets/minecraft/atlases/items.json` with the same sources in another
   order** (seen on a scratch copy; the datapack side is byte-identical). The chapter-1 generators are not in the brief's
   regeneration order.

## 6. Left as it is, with the reason

- `cm/cn/stabilize`: `data merge {NoAI:1b,Motion:[0,0,0]}` on the cannon every tick (46 µs [est]). Whether a NoAI mob can pick up
  motion between two ticks is vanilla behaviour the simulator does not model.
- `cm/tick`: 34 commands a mob, 15 of them the kind dispatch (≈ 44 µs [est]). A single dispatch function would save
  10–15 µs a mob but the chapter generators patch those lines, and a brain can carry two of the tags (an elite and its chapter).
- `cm/world`: the lure and 12 fixed scans a tick — a fixed cost, not per mob.
- `cm/ci/orbit` (120 µs a mob in the cc scenario, where cc brings its ci children [est]): `@e[tag=rlk_cmrot,limit=1]` five times; it stops at the first match, so
  the real cost depends on where that marker sits in the entity list. Not measured on the server, not changed.
- Display `tp` every tick (8–13 a mob): moving the parts onto the brain as passengers would remove them, but it changes how
  the rig is drawn (interpolation, rotation packets) and nobody can look at the client — a decision for the lead.

## 7. Gates (run on `f787ed47c`; the commits after it only add this file)

| gate | result |
|---|---|
| regeneration ×2 in the brief's order, on a copy of the committed tree with a fresh pack copy | both passes rc 0; pass 1 = pass 2 = the committed tree (0 differing files); pack hash `28943ee2…` both times = `rp_rel6` (0 pack files changed) |
| chapter-1 generators (`build_mobs.mjs`, `build_swordsman.mjs`) ×2 on that copy | 0 differing files against the committed tree |
| `python3 tools/check_mboss_pack.py` | `0 problem(s)` |
| `python3 -I tools/dev/rplint.py $RP` | `0 problem(s)` |
| `python3 -I tools/dev/atlas_px.py $RP` | 13.109 M px (≤ 13.2 M) |
| `loadcheck.sh … zm_final` on the real 26.3 server [server] | `0 function load failure(s)`, `Done (2.390s)` in the log |
| `hr/tests/ident_hr.py` (with the new allow group) | ALL IDENT_HR CHECKS PASSED |
| `hr/tests/test_cam.py ident` | ALL TEST_CAM CHECKS PASSED |
| `cb/tests/test_cb.py` | 418/418 passed |
| `cb/tests/chainparry.py` | 117 patterns, parryable hits 624 / 624 perfect, exceptions 0 |
| `cb/tests/test_np.py` | 125/125 passed |
| `bal/tests/test_bal.py` | 117/117 passed |
| `ar/tests/test_cm_ar.py` | ALL CM_AR CHECKS PASSED |
| `az/tests_cm/test_fw_az.py`, `test_fw_ap.py` | ALL FW_AZ CHECKS PASSED, ALL FW-AP CHECKS PASSED |
| checkers against the starting tree (`check_refs`, `check_macro data/rlk/function`, `check_nbtpath`, `mb/lint_mc`) | nothing new (check_macro 3712 = 3712, nbt paths invalid 0, lint_mc identical, check_refs identical but the function count) |

Not run: `test_seq`, `test_vi`, `test_wi`, `test_body`, `test_flow` (they are for `boss/scarlet`, `mboss/cam`, `player/`,
`view/`, `char/motion`, none of which this lane touched).

## 8. Deviations and decisions for the lead

- No real-server timing (section 1). If wanted: `tools/dev/prof` with 8 / 15 chapter-1 mobs on the starting tree and on this
  tree in one session.
- `load.mcfunction` and `uninstall.mcfunction`: one line each (`cmShW`), added after `cmShM`, nothing reordered.
- The sand scorpling and chapter 3's shared frozen function keep their whole-world selectors (3.2).
- Decisions: fault 2 (rigs while there is no body), fault 3 (forced aggro for NoAI brains), `cn/stabilize`, the `cm/tick`
  dispatch, passengers for the rig parts, whether the chapter-1 generators should join the regeneration order (and the atlas
  order they write).

## 9. Only a person in the game can check

1. Perfect parry and perfect dodge next to several custom mobs: before, every mob's model fell over and came back about a second
   later (and telegraph lines / a caster's held fireball vanished); now the mobs simply stand still for the held ticks.
2. A mob that is thrown or teleports far in one tick (strong knockback, an elite that teleports, the scorpling's burrow): its
   model must arrive with it in the same tick, as before.
3. The shield bearer's bar still follows its shield value (it is now written only when its width changes).
4. Mobs dying in a group: every death animation still plays to the end and nothing is left standing or floating afterwards.

## 10. Suggested README lines (not edited by this lane)

- 0-4 generator table: `tools/cm_rig_near.mjs` (chapter-1 rig files pass through it: `rig/near`, `rig/far`, `rig/pos_far`,
  bounded selectors) and `tools/ch2mob/rig_near.py` (the same pass for chapters 2 and 3, called by both chapter generators).
- `cm/` section: a rig looks for its parts within 8 blocks of its brain first (`rig/near`); `rig/far` is the old whole-world
  path. A new rig function that uses the working tag after `at @s` / `positioned` must not be bounded (the generators refuse).
- `cm/clean`: does nothing in a held tick of the beat; idle path while nothing is orphaned (`#cmClT tmp`, 40 ticks — raise it if
  a death animation ever gets longer than that).
- Objectives: `cmShW` (the shield bar's last written width).
- 0-8 tools: `tools/dev/sim/ze/zmobs.py prof | trace`.
