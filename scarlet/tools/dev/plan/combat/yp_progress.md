# Round Y, lane YP (the player: the double dodge removed, the out-of-combat sprint) — progress

Branch `wip/y-player` (from `origin/wip/y` 9d1447fb8), worktree `<S>/cb/wt_yp`, pack copy `<S>/rp_yp` (from `<S>/rp_rel5`; unchanged by
this lane: byte-identical to `rp_rel5`); `<S>` = the scratchpad of `y_brief.md`. Contract: `y_brief.md` §1 notes 3 / 4, §2 "YP", §3
(+ `h_common.md`, `v_brief.md` §4). Scratch `<S>/yp/` (`mksim.sh [dir]` = a copy of `tools/dev/sim` with the paths rewritten,
`suites.sh <tag> <suite ...>` (`SIMDIR=<dir>`), `fullregen.sh <tag>`, `out/` logs, `loco/` the gait strip; the sim copies, the
unpacked `origin/wip/y` tree of the before numbers and the client classes read with `javap` were deleted at the end — "How to run"
has the commands).

## Steps
- [x] read the brief and the lanes that built what changes (`wp_progress`, `wi_progress`, `xb_progress`, README 2 / 3 / 13)
- [x] 1 the double dodge removed: the hand functions, the generator (`build_player_beat.mjs`, `beat/clips.json`), the outputs it no
      longer writes deleted, the suites (test_cb, test_wi, test_body, test_input_hr, hrsim), README
- [x] 2 the out-of-combat sprint: `#viewSprintOoc` 300 -> 200, why x 3 looked awkward (measured), the eased multiplier
      (`view/sprint_ramp`, `#viewSprintAcc`), test_cb `sprint`, README 13
- [x] the perfect dodge's ghost mannequin leaves when a camera lock holds the player (`player/dodge/cut`; a note for lane YC)
- [x] ident_hr group `LANE_YP`, test_cam D1's prefix tuple (+ 'round Y')
- [x] gates on the final tree, the quick hrfair before / after, push (see "Gates")

## 1. The double dodge is gone (the user, 11-30: 「그리고 더블 닷지는 없애.」)
What a right-click does now (`player/dash` -> `player/dash_go` -> `player/dash_dir` / `dodge/len` -> `player/dash_move_tick` +
`dodge/speed*`; `player/dodge/away` from `player/def/dg_refund`):

| move (`#dgMv cb`) | when | travel | clip (rig characters) | mannequin characters |
|---|---|---|---|---|
| 1 twist | the dodge, no direction held | 0.4 b / 3 t along the view (0.2 0.12 0.08) | `dash` 6 t | crouch |
| 3 lunge-step | the dodge, moving / the F5 input held | 1.6 b / 5 t that way (0.5 0.4 0.35 0.2 0.15) | `dash_l` 10 t | crouch |
| 4 back-step | the stamp avoided an attack (perfect / loose / 홍련's pip query), once per stamp | 2.7 b / 4 t straight away from the attacker (0.9 0.8 0.6 0.4) | `dash_b` 8 t facing the attacker (not over `pdodge`) | crouch |

Unchanged: one stamp per dodge (perfect window 0-2 t for every class, loose 3-6 t for normal / elite, the start-spot box, +10 pt
energy, the beat and the back handspring of the perfect dodge), cooldown 18 t / 12 t after an avoided attack (질주 2: 14 / 10), round
X's body rule for the three moves (`player/dodge/body` -> `dodge/stop`), `player/dodge/cut` when a locked sequence holds the player.
**A press inside the cooldown starts nothing**: `player/dash` -> `player/dash_fail` (no stamp, no window, no move, the cooldown runs on;
the dull sound once on a fresh press, none on the 4-t repeats of a held click — as before round W).

### Removed
| what | where |
|---|---|
| the second-press branch | `player/dodge/again` (file gone); `player/dash` calls `player/dash_fail` inside the cooldown and no longer sets `#dgN` |
| the cartwheel's move | `#dgMv cb 2`: `player/dodge/speed2` (file gone), its lines in `dodge/speed`, `dodge/len` (6 t), `dash_go` (the direction kept after a back-step, `#dgPrev`), `dash_dir` (`dodge/side`), `dash_move_tick` (`dodge/clear`), `dodge/away` (direction only while a cartwheel moves) |
| its direction rules | `player/dodge/side` (sideways-and-back of the nearest enemy ahead, the alternation `#dgSide cb`, tags `rlk_dgfr` / `rlk_dgref`), `player/dodge/clear` + `clear2` (stop 0.7 b short of a mob) — files gone. `player/dodge/stop` stays: the body rule calls it |
| its sound | `player/dodge/snd_flip` (wind_charge burst + dragon flap + leather) — file gone; `dash_go` always plays `snd_step` |
| its clips | `dash2` in `tools/player_motion/beat/clips.json` (713 lines) and `DODGE_CLIPS`; the compiled clip of arle / skirk / navia (`char/motion/clips/<char>/dash2/**`, 13 files each), `char/motion/{arle,skirk,navia}_fx/dash2`, `char/motion/events/<char>/dash2`, `tools/player_motion/compiled_clips.json` (3 entries: 67 -> 64 clips) |
| the stand-in rig path | `char/motion/dash2`, `char/motion/lite/start_f`, `lite/face`, `lite/f/{0..9,pose}` (generator: `LITE_CLIPS` = pparry, pdodge only), `lite/tick`'s `plClip 3` line; `rlk:tick`'s line that ticked the stand-in rig without a beat (round W integration) and `player/dodge/cut`'s `lite/stop` line — the stand-in rig now plays inside a beat only and the beat removes it |
| the chained cooldown | `again`'s `dashCool += #dashCoolT` |
| constants / holders in `load` | `#dgChW tmp` (10), `#dgN cb`, `#dgPrev cb`, `#dgSide cb`; `combat/rc_hold`'s held-repeat flag `#rcRep tmp` (it only told `again` that a repeat is not a second press) |
| tests of it | test_cb `double` (16 checks) -> `moves` (15: the tables, the three moves, a second press 1 / 4 / 10 / 17 t later starts nothing, the next dodge when the cooldown is over, no window from a refused press); test_wi `dodgecam`'s policy `double` and `dodgelock`'s move `cartwheel`; test_body `moves`' cartwheel row; test_input_hr's and hrsim's double-dodge branch |

**Files deleted: 127** (`git rm`; the player rig generators only overwrite — README 0-4 — so outputs they stop writing are deleted by
hand, checked against a fresh generation into an empty datapack, `<S>/yp/gen_list.txt`):
- hand-written (6): `player/dodge/{again,side,clear,clear2,snd_flip,speed2}.mcfunction`
- generated, the cartwheel's (59): `char/motion/dash2`, `char/motion/clips/{arle,skirk,navia}/dash2/{start,spawn,pose,pose/0..9}` (39),
  `char/motion/{arle,skirk,navia}_fx/dash2` (3), `char/motion/events/{arle,skirk,navia}/dash2` (3), `char/motion/lite/f/{0..9,pose}` (11),
  `char/motion/lite/{start_f,face}` (2)
- generated, stale since round W (62; found by the same comparison, unreferenced: the clips' dispatchers stop at their length):
  `char/motion/clips/{arle,skirk}/dash/pose/7..10`, `clips/navia/dash/pose/7..12` (the old 10 / 12-t dash clips; `dash` is 6 t),
  `clips/{arle,skirk}/{pdodge,pdodge_i}/pose/14..21`, `clips/navia/pdodge/pose/14..21`, `lite/d/14..21` (round V's 21-t perfect dodge;
  `pdodge` is 13 t). test_cb `static` now fails on a pose file past a dodge / beat clip's length.
Stale score holders in old worlds (`#dgN`, `#dgPrev`, `#dgSide` on `cb`, `#dgChW`, `#rcRep` on `tmp`) are harmless fake players; nothing
reads them. No resource-pack file was the cartwheel's alone (clips are datapack functions; `diff -rq rp_rel5 rp_yp`: identical).

### What depended on it
| reader | now |
|---|---|
| item hooks `on_dash` / `on_dash_move`, 질주 4's wind, the tutorial counter | once per dodge (was once per move: twice in a double dodge) — at most one per cooldown, as before round W |
| `player/def/dodge_stamp` (windows, box, energy) | one stamp per dodge; a refused press opens nothing (test_cb `moves`: a strike 1 t after a refused press lands) |
| the F lock / chains | untouched (test_cb `lock`, chainparry) |
| hrsim (hrfair2, test_bal_hr, pat_*, test_metro, test_input_hr) | the cooldown model without the second-press branch; the quick hrfair below |
| lane WI's seams (`test_wi`) | `dodgecam`: the second run presses again 3 t after every dodge — every press inside the cooldown is checked (no stamp, no move 2), and the runs in which all extra presses were refused must equal the first run (where the cooldown had run out the extra press is simply the next dodge); `dodgelock`: the move `again` (twist + a refused press), no dodge ever shows the stand-in rig |

## 2. The out-of-combat sprint (the user, 11-30: 「비전투 시 달리기 속도 증가가 어색해. 일단 수치를 좀 줄여보자.」)
- **The number**: `#viewSprintOoc tmp` 300 -> **200** (walking x 2 = 0.432 b/t = 8.6 b/s; x 3 was 0.648 b/t = 13 b/s). Still one number in
  `load`, read only by `view/move` (test_cb `sprint` checks both).
- **Fixed (cheap, new)**: the multiplier is eased. `view/move` keeps the multiplier in force in `#spR view` and `view/sprint_ramp`
  moves it toward this tick's target (`#spM`: `#viewSprintOoc` out of combat, `#viewSprint` in a fight) by `#viewSprintAcc tmp`
  (new, 10 %p a tick; 0 = at once = the 11-16 behaviour). Out of combat a sprint starts at x 1.4 and is at x 2.0 on its 7th tick
  (0.35 s); a fight that starts mid-sprint eases x 2.0 -> x 1.3 over 7 ticks instead of dropping in one; a tick without the sprint
  multiplier (standing, walking, swinging, a dodge moving, a move lock) resets it to the fight value. **In a fight nothing changes**: a
  sprint begun there is x 1.3 from its first tick (start value = target). Cost: 2 commands per `view/move` tick, 10 on a sprinting tick.

### Why x 3 looked awkward (measured; `tools/dev/sim/cb/gait_stats.mjs`, the strip `review/y/yp_sprint_gait.png`, the 26.3 client bytecode)
Speeds: walk 0.2159 b/t, the fight's sprint x 1.3 = 0.281, x 2 = 0.432, x 3 = 0.648.
1. **Rig characters (아를레키노, 스커크, 나비아): the legs were frantic, not sliding more.** `char/motion/loco/observe` already scales the
   cycle rate with the body's measured speed (rate % = centiblocks a tick x 100 / stride 30 for the run; cut at 200 %), so the brief's
   example fix exists. The 16-frame run cycle: x 1.3 -> 94 % = 17.1 t a cycle = 140 steps/min; x 2 -> 144 % = 11.1 t = 216 steps/min;
   **x 3 -> 216 %, cut to 200 % = 8 t = 300 steps/min, two authored frames per tick (8 poses per cycle)** plus 8 % more slide from
   the cut. The planted foot of this rig always slides (the cycle's law is 0.30 b a frame, the stance foot travels 0.12-0.14 b a
   frame: 0.7-1.0 b of slide per stance at ANY speed, x 3 only adds 0.1 b) — the run is a stylised glide by design; what changed at
   x 3 was the cadence. At x 2 the cadence is a sprinter's, not a cartoon's. (Also at x 3: `observe` treats > 1.00 b a tick as a
   teleport — reached with 156 % move speed — and the gait would stop; at x 2 that needs 234 %.)
2. **Mannequin characters (루미네 — the default —, 클로린드, 로노바, 네페르): the feet skate, and a datapack cannot change it.** The limb swing
   is the client's: `LivingEntity.updateWalkAnimation` = `walkAnimation.update(min(dist x 4, 1), 0.4, 1)`, `WalkAnimationState.update`:
   `speed += (target - speed) x 0.4; position += speed` (javap of the 26.3 client), legs `cos(position x 0.6662) x 1.4 x speed`
   (`HumanoidModel`). The phase saturates at 0.25 b a tick: one leg cycle is 9.43 t whatever the speed, so the body covers 2.65 b a
   cycle at x 1.3 (1.12 x the 2.36 b of the cap — vanilla's own sprint), 4.07 b at x 2 (1.73 x: what a Speed II-III potion looks
   like), **6.11 b at x 3 (2.59 x)**: the same run animation while the body glides at 13 b/s.
3. **No acceleration**: `view/move` rewrites the avatar's Motion every tick, so 0 -> 13 b/s happened in one tick, and the multiplier
   fell 3.0 -> 1.3 in the tick a room's fight began. Fixed by the ease above.
4. **The stop**: with no input the Motion is left to ground friction (x 0.546 a tick): the avatar slides 0.34 b after the fight's sprint,
   0.52 b after x 2, 0.78 b after x 3, while a rig character is already blending into its idle pose.
5. **The dodge is slower than the sprint**: view/move rests while a dodge moves; a lunge-step is 1.6 b in 5 t, the sprint covers 1.40 b
   (fight), 2.16 b (x 2), 3.24 b (x 3) in the same ticks: out of combat a dodge is a brake (0.56 b lost at x 2, 1.64 b at x 3).
6. **Jumps**: the Motion is written in the air too; a sprint jump (about 12 t) covers 3.4 b (fight), 5.2 b (x 2), 7.8 b (x 3).
7. **Camera / FOV**: the camera rider sits on a seat riding the avatar, so the camera takes the avatar's motion 1 : 1 with no lag
   (nothing to tune without rebuilding the view); the sprint FOV is the client's `(movement_speed / walking speed + 1) / 2` on the
   `rlk:view_sprint` modifier of + 10 % = + 5 % FOV, the same in and out of combat (README said "+30%": corrected).
8. **Turning**: the travel direction follows the input at once, the body yaw at 45 deg a tick (`#viewTurn`): a 90-degree change is
   0.56 / 0.86 / 1.30 b travelled side-on (fight / x 2 / x 3). The sprint only goes forward and forward-diagonal, so sharp changes
   come from the camera. (12-22e: `#viewTurn` is gone; the avatar looks the new way at once, the rig turns after it and the speed follows in
   four ticks: `tools/dev/plan/split/avatar.md` 1.2.)

### Left (what each would take)
| what | would take |
|---|---|
| mannequin feet at x 2 (1.73 x) | a locomotion rig for the four mannequin characters (the part models exist: the cutscene actor's; needs walk / run / idle / air sets in `locomotion.json` and a swap with the mannequin around every `/swing`) — days; or a lower out-of-combat number for those four (two lines in `view/move`, a design call) |
| rig: at 144 % the cycle advances 1 or 2 frames a tick (uneven leg speed) | the run sets compiled at half-frame steps (generator only, + 96 pose files; changes the fight run's sampling too — needs a look in the game) |
| rig: upright run (torso lean 2-4 deg) at 8.6 b/s | a sprint pose set picked by speed (lean, longer stride, arm pump: 3 characters x 2 sets) + a phase-keeping switch in `loco/tick` — about a day with sheets |
| the stop slide 0.52 b | 2-3 lines in `view/move`'s no-input branch behind a "sprinted last tick" gate (must not damp knockback) |
| the dodge as a brake out of combat | design: scale the out-of-combat lunge-step with the speed, or let the sprint resume at full multiplier after a dodge |
| the 5.2-b sprint jump | 1-2 lines capping the air speed, if a room's geometry needs it |
| FOV the same + 5 % | the modifier's value picked by the multiplier (3-4 lines in `view/sprint_fov`) — taste |
| `loco/observe`'s teleport threshold (1.00 b a tick) and the 200 % cut | one generator line each, only if the number goes up again |

## Requests / notes for YC
- **The stand-in rig (`rlk_pl`, item displays) can no longer exist outside a beat**: its only beat-less user was the cartwheel. It is
  started by `char/motion/beat/parry` / `beat/dodge` and removed by `beat/off` (`player/def/beat/end`) or `lite/tick`'s own stops; the
  mannequin it hides gets `invisibility infinite` + empty hands (`lite/hide`) and is restored by `lite/stop`. If a beat is cut by a
  sequence start, `beat/end` runs one tick into the lock (round V) — `test_vi swap` / `beatseq` keep proving one visible body.
- **The perfect dodge's tint** (`char/motion/beat/tint_on`): `Glowing:1b, glow_color_override:16747660` (0xFF8C8C, pink) +
  `custom_model_data` colour 16755376 on every body part of the showing rig (`rlk_pm` / `rlk_pl` item displays, not the weapon); the
  catalyst characters' floating catalyst gets `Glowing:1b, glow_color_override:16774020` from `wglow_on`. Cleared by `tint_off` /
  `wglow_off` (the landing on beat tick 7, or `beat/off` from `player/def/beat/end`: the beat's clock ends it when `#mbCam` /
  `#mbCine` / `rlk_mb_camh` is seen, i.e. one tick into a lock). These are displays, not living entities, and `char/cine/hide` puts
  `rlk_pm` / `rlk_pl` parts out of view range every tick of a sequence (`hide_one`), so a tinted part should not be drawn — but
  `tint_off` only acts while `pbTint` is 1: a part that kept `Glowing:1b` with `pbTint` already 0 would glow pink again when
  `char/cine/stop` restores its view range. Not seen in the suites (test_vi `beatseq` / `swap`); worth one assertion in your check
  (no `rlk_pm` / `rlk_pl` display with `Glowing:1b` once a sequence holds).
- **The perfect-dodge ghost — a living entity a spectator can see; fixed on this side.** `player/def/fx/pd_ghost(_m)` summons a
  `minecraft:mannequin` with the character's profile, `invisibility` (infinite) + `Glowing:1b`, team `rlk_cbred` (white outline), tags
  `rlk_cb_fx rlk_cb_ghost rlk_pet`, at the dodge's start spot; `fx/tick` ages it on every real tick (no hold or lock pauses it) and
  after 8 ticks `fx/ghost_out` switches the glow off and moves it to the far chunk (1000000.5 400 1000000.5), where the next tick
  kills it. So it never outlives 9 ticks — but a sequence that starts within 8 ticks of a perfect dodge had a translucent copy of
  the character (15 % white x the skin, plus the outline) standing where the dodge began for the first ticks of the lock.
  **Now** `player/dodge/cut` (player/tick's head line while the player carries `rlk_mb_camh`, i.e. from the lock's second tick) sends
  any ghost through `fx/ghost_out` at once (test_cb `fx`). It is a mannequin (arms down), not the zombie-armed shape of shot_43, and
  its window is short — probably not the cause, but your "no visible living entity on a held tick" check should know its tags; on
  the lock's FIRST tick it can still exist (player/tick runs before the fight tick that starts the sequence): add
  `execute as @e[tag=rlk_cb_ghost] run function rlk:player/def/fx/ghost_out` to the sequence starts' kill list if the check wants
  tick 0 clean too.
- **`player/dodge/cut`** (a dodge in flight when the lock takes the player) no longer stops a stand-in rig (none can be alive there
  without a beat); the crouching mannequin is stood up as before, and the ghost above is moved out. The hidden avatar itself (mannequin, blank skin during a lock) is
  round V's.
- This lane did not touch `char/cine/**`, `tools/mboss_scarlet/**`, `tools/player_motion/cine/**`, `build_blank_tex.py`.
  `test_cam.py` D1's prefix tuple gained `'round Y'` (one line + two message strings) — the same edit lane YC needs.

## Files outside the player's dodge / view that differ from `origin/wip/y`
| file | why |
|---|---|
| `tick` | the stand-in rig's beat-less tick line removed |
| `combat/rc_hold` | the held-repeat flag `#rcRep` removed |
| `load` | `#dgChW`, `#dgN`, `#dgPrev`, `#dgSide` gone; `#viewSprintOoc` 200; `#viewSprintAcc` 10 |
| tools: `build_player_beat.mjs`, `build_player_rig.mjs` (a comment), `player_motion/beat/clips.json`, `player_motion/compiled_clips.json` | the clip `dash2` and its stand-in rig path are no longer generated |
| tests: `cb/tests/test_cb.py`, `hr/tests/{test_wi,test_body,test_input_hr,test_cam,ident_hr}.py`, `hr/tests/lib/hrsim.py`; new `cb/gait_stats.mjs`, `cb/gait_strip.py` | above |
| docs: README 0-8 / 0-9 / 2 / 3 / 6 / 12-1 / 13, this file, `review/y/yp_sprint_gait.png` | |
No boss, mob, arena or room file differs (ident_hr: group `LANE_YP`).

## Pack files
None (`diff -rq <S>/rp_rel5 <S>/rp_yp`: identical after two full regenerations; atlas 13 109 184 px).

## Gates (the final tree; suites from fresh copies of `tools/dev/sim` outside the tree, logs `<S>/yp/out/`)
| gate | result |
|---|---|
| regeneration (README 0-4 order) | three rounds (one after the generator change, two on the final tree): no generated file outside this lane's changes differs, `git status` and the tree hash the same after rounds 2 and 3 (`0e7b446b000638e9`), pack hash `3530815e55d904ce` every round = `rp_rel5`'s (`diff -rq`: identical) |
| `check_mboss_pack.py` | 0 problems (4 mid-boss, 4 chapter, 3 special modules, 7 arenas) |
| loadcheck `yp1` / `yp2` (26.3 server; the final data) | 0 function load failures; `Starting minecraft server version 26.3`, `Loaded 1871 advancements`, `Done (0.684s)!` |
| `rplint.py rp_yp` / `atlas_px.py` | 0 problems / 13 109 184 px (13.109 M <= 13.2 M; 1 510 sources) |
| cb: test_cb | 418 / 418 (was 402: `double` 16 -> `moves` 15, new `sprint` 12, `static` + 4, `fx` + 1 the ghost under a lock) |
| cb: chainparry | 117 patterns, 624 / 624 parryable hits perfect, 0 refused, 0 exceptions |
| cb: test_np / test_rm | 125 / 125 / ALL |
| bal: test_bal / test_bal_boss | 117 / 117 / 117 / 117 |
| hr: test_body | 329 / 329 (was 331: the cartwheel's two `moves` rows gone); fight 310 runs, 23 797 ticks, 0 nearer than 1.4 b, 0 knocked toward her |
| hr: test_wi | 220 / 220 (was 215): dodgecam 120 runs, 118 back-steps, 0 cartwheels, 838 b travelled, the camera inside her on 0 of 8 274 ticks; 219 presses inside the cooldown, none stamps a dodge or starts a second move; 45 of the 60 `again` runs (every extra press refused) equal their `step` run; dodgelock 7 characters x 4 moves x every lock age |
| hr: test_vi / test_input_hr / test_metro | 208 / 208 / 19 / 19 / 33 / 33 |
| hr: pat_p1 / pat_ghost / test_flow / test_bal_hr / test_scarlet | 559 / 65 / 40 (the whole fight 402 commands a tick) / 79 / 48 (P1 545, P2 550; budget 830) |
| hr: ident_hr / test_cam / gen_check_hr | passes (group `LANE_YP`: new `view/sprint_ramp`; the other files fall in the round V / W / X groups) / ALL (D1 reads the round V / W / X / Y groups) / 28 of 28 |
| validators against `origin/wip/y` | `check_refs`: the same findings (functions 55 052 -> 54 926 = - 127 + 1); `check_macro data`: 3 748 -> 3 712 problems, none new (36 fewer: the removed clips' "called with storage" kind); `check_nbtpath`: invalid 0 on both; `mb/lint_mc`: 53 011 problems on both, the same lines |

**Balance** (hrsim's cooldown model without the double dodge; hrfair 2.0 `--quick`, seed 11, 63 runs, on `origin/wip/y` and on this
tree: `<S>/yp/out/hrfair_q_base.log` / `hrfair_q.log`; the base run equals lane XB's final quick run). No balance value was changed.
**Every target row T1-T13, W35, T13f is identical.** Two detail rows move — the free-fight dodger (a dodge at h - 1 +- 1 for every
hit, never parries; no band covers it, T12 looks only at the N hits it times and stays 100 %):
| row | before | after |
|---|---|---|
| P1 dodger s1: intake %/min; worst 40 t | 32.5; 10.1 | 43.7; 10.1 |
| P2 dodger s1: intake %/min; worst 40 t | 38.1; 13.4 | 42.5; 14.6 |
(It dodges every hit of a chain; the second press inside the cooldown used to be a double dodge with its own window, now it is
refused, so the chain's later hits land — the parry is the answer to a chain, as before round W.)

## Only a person in the game can check
README 0-9 「홍련 — 게임에서 확인할 것」, the 11-30 round Y block YP①-YP⑤.

## How to run
```bash
S=<scratchpad>; W=$S/cb/wt_yp/roguelike; RP=$S/rp_yp; cd $W
# the whole regeneration (README 0-4; twice: `git status` the same, the pack hash the same)
node tools/build_scarlet_rig.mjs --resourcepack $RP && python3 tools/build_mboss_hr_fx.py --resourcepack $RP \
  && python3 tools/build_bossbar.py --resourcepack $RP && python3 tools/build_combat_fx.py --resourcepack $RP \
  && node tools/build_player_rig.mjs --datapack . --resourcepack $RP && python3 tools/build_player_audio.py \
  && python3 tools/build_blank_tex.py --resourcepack $RP && bash tools/dev/regen_all.sh . --mobs \
  && python3 tools/build_mboss_bf_fx.py --skip-rp && python3 tools/build_mboss_fg_fx.py --skip-rp
# outputs the player rig no longer writes: generate into an empty datapack and compare the file lists (it never deletes)
node tools/build_player_rig.mjs --datapack <empty dir> --resourcepack <rp copy>
# the suites from a copy of tools/dev/sim outside the tree (the paths rewritten; never re-copy it while a suite runs from it)
SIM=$S/yp/sim; rm -rf $SIM; cp -a $W/tools/dev/sim $SIM; (cd $SIM && grep -rl --exclude='*.md' --exclude='*.json' \
  2f5e7b47-ba2f-58bc-b880-1598991e2f8e . | xargs sed -i "s|/tmp/claude-0/-home-user-rlk/2f5e7b47-ba2f-58bc-b880-1598991e2f8e/scratchpad|$SIM|g")
cd $SIM/cb/tests && python3 test_cb.py $W [static input lock cool moves sprint ...]
cd $SIM/hr/tests && python3 test_wi.py $W [dodgecam|dodgelock] && python3 test_body.py $W [moves|fight]
cd $SIM/hr/review/bal && python3 hrfair2.py $W --out <dir> --jobs 2 --quick       # seed 11, 63 runs
# the sprint's gait numbers and the strip
node tools/dev/sim/cb/gait_stats.mjs $W [-v]
node tools/dev/sim/cb/gait_stats.mjs $W --json arle > arle.json && python3 -I tools/dev/sim/cb/gait_strip.py arle.json out.png
```
