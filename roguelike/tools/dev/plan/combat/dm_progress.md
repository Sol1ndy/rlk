# Round D, lane DM — the avatar's death motion (progress)

Branch `wip/d-motion` (from `origin/wip/d` 1dff24386). Contract: `d_brief.md` 0, 1, 2, 3, 5 and `z_brief.md` 0, 1.
The user: the avatar kneels — both knees land — then the head drops quickly (「툭」), and stays like that.

## Steps
- [x] the clip `death` in the beat pipeline (`tools/player_motion/beat/clips.json`), one body track for all seven characters
- [x] the rig characters' clips `death` / `death_i`, the stand-in rig's frames `char/motion/lite/k/*`
- [x] the runtime `char/motion/death/*` and the two contract functions `player/death/pose_on` / `pose_off`
- [x] the published ticks in `load` (`#dmKnee` / `#dmHead` / `#dmLen tmp`), checked by the generator against the clip
- [x] the knee sound (vanilla)
- [x] the test `tools/dev/sim/cb/tests/test_death_pose.py` (94 checks), a probe on the real 26.3 server
- [x] the pictures for the user: `review/d/death_arle.jpg`, `review/d/death_lumine.jpg`
- [x] the gates of `d_brief.md` 5

## 1. What the player sees
`function rlk:player/death/pose_on` (as the player) starts the motion on whatever the avatar is; it ends in a pose that is
held until `function rlk:player/death/pose_off`.

| tick after `pose_on` | what happens |
|---|---|
| 0 | the pose the rig shows is blended over 2 ticks into the standing frame (a running clip is released; no rig: a new one stands at frame 0) |
| 3 | a stagger: the head tips back 10°, the knees unlock, the arms go slack, the weapon starts to sink |
| 5–11 | the knees buckle and the body falls onto them (hips 0.72 → 0.54 b, faster every tick); the weapon's tip is on the floor from tick 7 |
| **12** | **both knees land** (hips 0.48 b, the shins flat on the floor) — `#dmKnee tmp`; the knee sound |
| 13–15 | the jolt: the head nods, the torso sways on forward to 26° (tick 15), the arms swing ahead |
| 18 | caught: the hips sink back toward the heels (0.45 b), the head is held up for a moment |
| 19–**22** | **the head drops** in four ticks: 11° → 27° → 46° → 58° against the torso — `#dmHead tmp` |
| 24 | a small rebound (45°) |
| **26** | the end pose (head 50°, torso 16° forward, hips 0.43 b, arms hanging, the weapon lying on the floor by its tip) — `#dmLen tmp`; held |

- The ticks count from a call on the tick path (anything under `rlk:tick`): the pose's driver runs at the end of that same
  server tick. Called from a scheduled function (`schedule function … Nt`), everything is one tick later.
- The knee sound: `minecraft:block.wool.fall` (volume 0.7, pitch 0.6) + `minecraft:entity.player.small_fall` (0.18, 0.6), source
  `player`, at the avatar, to the player, on tick 12 only. No other sound, no particles, no cards, no glow, no tint.
- 아를레키노 · 스커크 · 나비아 play it on their own rig with the weapon of that moment (spear / scythe, sword / cryo sword,
  halberd); 루미네 · 클로린드 on the stand-in rig with the held sword; 로노바 · 네페르 on the stand-in rig with empty hands. No new
  part model was needed. The mannequin is hidden while the pose is on, as during any rig clip.
- Each weapon is let down by its own model: the generator pitches it until its lowest corner is 0.03 b over the floor at the
  hand's height of that tick, so a long spear lies flatter than a short sword and 나비아's axe head rests on its edge.

## 2. The contract functions (for lane DS and the lead)
- `rlk:player/death/pose_on` — `@s` = the player. One line: `function rlk:char/motion/death/on`. A second call while the pose is
  on changes nothing (it only keeps the driver alive). Developer mode (no avatar): nothing is built; the pose appears if an
  avatar does.
- `rlk:player/death/pose_off` — `@s` = the player. One line: `function rlk:char/motion/death/off`: the rig of the pose goes, the
  mannequin shows again with its weapon, the clip / gait state is what `char/motion/stop` + `lite/stop` leave (the weapon
  sheathed); a rig character's gait rig stands again from the next `char/motion/tick`. With no pose on: 3 commands, nothing changes.
- While the pose is on (`dmOn` 1 on the player):
  - the rig rides the avatar and faces as it does. A `tp` or a turn of `rlk_av` anywhere in the tick is followed in that tick
    (the driver runs after every tick function). Do not `tp` the rig's displays.
  - `char/motion/tick`, `char/motion/start` (every clip start), `dash`, `dash_l`, `dash_b`, `beat/parry`, `beat/dodge`,
    `beat/wglow_on`, `beat/tint_on` return on their first line. `dead` may be 0 or 1.
  - what removes the rig (`char/motion/stop`, `lite/stop`, a `/reload`, a new avatar, the view removed while the player is
    offline, a character swap) is repaired at the end of that tick: the rig is built again at the current frame.
    `char/motion/cleanup` and `beat/off` find nothing to stop (the pose keeps `pmActive` / `pmVisible` / `plActive` 0).
- **Order in `player/die`**: call `pose_on` before `char/motion/cleanup` (today's first line) to get the blend out of the
  running clip; after it the rig is already gone and the motion starts with a cut to frame 0. Both work.
- **Every way out must call `pose_off`** (respawn, the run reset, the lobby): while `dmOn` is 1 no clip starts.
- At tick 0 the avatar is turned to the heading the rig shows (a clip may face the camera or a locked basis, the mannequin
  another way); from then on the rig follows the avatar.

State (all in `load` / `uninstall`): objectives `dmOn` (1 = the pose is on; fake player `#on dmOn` = somebody holds one), `dmT`
(the frame shown, 0..26; -1 until the end of the first tick), `dmKind` (1 arle/death, 2 arle/death_i, 3 skirk/death,
4 skirk/death_i, 5 navia/death, 9 the stand-in rig), `dmChar` (the `#charN` the rig was built for); constants `#dmKnee tmp` 12,
`#dmHead tmp` 22, `#dmLen tmp` 26.

**Tuning the timing**: the source is `clips.json` → `clips.death` (`keys`, `marks.knee`, `marks.head`, `length`). Change it,
change the three `#dm* tmp` lines in `load` to match, regenerate. The generator stops if the lines and the clip disagree.

## 3. How it is built
- **Why a state of its own.** The clip runtime switches itself off for a dead player (`char/motion/tick` → `cleanup`,
  `player/tick` 79 → `stop`, the beat's end removes the stand-in rig) and lane DS may reorder `player/die` / `player/tick`. The
  pose therefore does not live in `pmActive` / `plActive`: `death/on` starts the compiled clip (its own `start`: the release
  of the running clip, the 2-tick blend, the weapon in the hand) and then takes it out of the clip runtime (`death/take`).
- **The driver** `char/motion/death/run`: no executor, scheduled `1t` by `death/on` and by itself while `#on dmOn` is 1;
  `char/motion/init` (a reload) schedules it again. It calls `death/tick` as the player: rebuild if the rig is missing or the
  character changed (`death/build`), the next frame until 26 (`death/step`; the knee sound on 12), the mannequin hidden, every
  display turned to the avatar, `ride/late` (called, not scheduled: off the avatar while it is shrunk or crouched, on it
  again after). With no avatar the clock runs on and a stand-in rig left behind is removed (`death/gone`).
- **Frames**: `death/f/<kind>` → `clips/<char>/death[_i]/pose/<t> {step:1}` or `lite/k/<t>`; 27 frames, 11 `data merge` lines
  each, one frame a tick with a 1-tick interpolation.
- **New clip options in `build_player_beat.mjs`** (only `death` uses them; the other beat clips compile byte-identically):
  `contact: [[from, to]]` — the lowest corner of the leg boxes on the floor and the ankles in place (shift Y and Z solved per
  tick), `marks`, a key's `blade` as `{rest: [x, z], lift, max}` — the heading `[x, z]` pitched down until the weapon's lowest
  model corner is `lift` over the floor (bisection on the real element boxes of the weapon model, at most `max`° down), `roll`.
- No new generator: nothing to add to the regeneration chain.

## 4. Files
Hand-kept (single added lines in the shared ones):
- `data/rlk/function/player/death/pose_on.mcfunction`, `pose_off.mcfunction` — the stubs filled (header + one call).
- `data/rlk/function/load.mcfunction` — 5 lines after `scoreboard objectives add pbTint dummy` (a comment + the four
  objectives); 6 lines under `# ===== 조절 지점 =====`, after `build_rift.py`'s two lines (that generator puts its block
  first under the anchor): 3 comment lines + `#dmKnee` / `#dmHead` / `#dmLen tmp`.
- `data/rlk/function/uninstall.mcfunction` — 5 lines after `scoreboard objectives remove pbTint`: the four removals and
  `schedule clear rlk:char/motion/death/run`.

Sources: `tools/player_motion/beat/clips.json` (`clips.death`, the top `note`), `tools/build_player_beat.mjs`,
`tools/build_player_rig.mjs`, `tools/build_player_locomotion.mjs`.

Generated (`node tools/build_player_rig.mjs --datapack . --resourcepack $RP`): new `char/motion/death/**` (20 functions),
`char/motion/lite/k/**` (28), `char/motion/clips/{arle,skirk}/death{,_i}/**`, `clips/navia/death/**` (30 each),
`{arle,skirk,navia}_fx/death*`, `events/{arle,skirk,navia}/death*` (empty: comment only); changed: the guard line in
`char/motion/{tick,start,dash,dash_l,dash_b,beat/parry,beat/dodge,beat/wglow_on,beat/tint_on}`, one line in
`char/motion/init`; `tools/player_motion/compiled_clips.json` (69 clips, was 64).

Tests / docs: `tools/dev/sim/cb/tests/test_death_pose.py` (new), `tools/dev/sim/hr/tests/ident_hr.py` (group
`round D motion`), `tools/dev/sim/hr/tests/test_cam.py` (D1's prefix tuple gets `'round D'`), this file,
`review/d/death_arle.jpg`, `review/d/death_lumine.jpg`.

**Resource pack: no file added or changed** (`diff -rq $S/rp_rel7 $S/rp_dmotion`: 0; tree hash 5cddb65a…, 4 975 files).

## 5. How each claim was verified
| claim | how |
|---|---|
| the clip exists for all seven; frames 0..26 for each of the 9 kinds, pose lines only; no fx / sound / event / glow in the clips | simulator suite, `static` (reads the generated files) |
| no part under the floor on any tick | simulator suite, `floor`: the real frames with the real part and weapon models of the pack through the offline rasteriser's geometry. Lowest body corner −0.016 b on every tick of every kind (the standing rig's own sole: the overlay layer of the legs dips that far in every pose of the game; the pass line is −0.02); lowest weapon corner +0.029 b (rig weapons: the real models; the held sword: a band over the sprite's diagonal, the sprite is not in the repository). Also the generator's own check on every run (leg boxes, weapon corners) |
| knees land on 12, head dropped on 22 | `floor`: from the frames — the shins are flat from tick 12 on; the head-to-torso angle peaks on 22 (under 10° four ticks earlier) and settles back |
| one frame a tick, the sound on 12 only, at the avatar | simulator suite, `timeline` (all 9 kinds, 40 ticks each); the real server: `dmT` 11 twelve ticks after `pose_on`, 26 later |
| blend from a running attack clip / beat clip, the heading kept; a cut after `cleanup` | simulator suite, `start` |
| the end pose is held against everything | simulator suite, `hold`: 220 ticks × 4 characters (아를레키노, 나비아, 루미네, 네페르) with `char/motion/tick` every tick (dead 1 and 0), attack requests, clip starts, guard, the beat's parry / dodge / glow / tint, the three dodge clips, knockback, a tp + turn, `cleanup`, `stop`, `lite/stop`, `beat/off`, a reload, a new avatar, the avatar gone 4 ticks, a character swap and back, a second `pose_on`, the player offline 6 ticks: at the end of every tick the full rig shows frame 26, rides, faces as the avatar, the mannequin hidden, nothing glows, no sound; rebuilt only on the ticks where something removed it |
| `pose_off` = a fresh spawn | simulator suite, `off`: scores `pm* pl* dm* pb*`, the clip storage, the rig, the mannequin equal to a world just loaded, except the parameter scores that the pack's own lifecycle reset also leaves after the same play (`pmChar`, `pmLen`, `pmSpeed`, `pmStep`, `pmLocSpeed`, `pmPX`, `pmPZ`, `pmRigChar`, `pmWantW`; listed by the test from a reference run); and the 12 ticks after it equal the fresh world's |
| commands per held tick | simulator suite, `cost`: 40 (1 guard in `char/motion/tick` + 39 in the driver; a standing 아를레키노's `char/motion/tick` + `ride/late` is 193). `pose_off`: 70–72 commands once |
| the functions do on the real server what the simulator says | real 26.3 server (a copy on its own port, queued on the loadcheck lock; an armor stand as `@s`, the probe's tick function calling `death/tick` — `death/run` looks for a real player): 11 displays built, all 11 riding the mannequin at feet + 1.8, facing its yaw; `dmT` 26; the head and weapon transformations read back equal frame 26 of the files (아를레키노, 나비아; 루미네's head); the weapon item is the spear / the halberd; the mannequin invisible; after a `tp` + `rotate` of the mannequin the displays are there and face 135; after `char/motion/stop` and `lite/stop` the rig is back with frame 26; `#charN` 5 → 1: 0 + 11 displays; `pose_off`: no display, scores 0, no effect on the mannequin. In the probe's copy `rlk:tick` line 40 (remove the view while nobody is online) was deleted, or nothing could be held without a player |
| a `1t` schedule from the tick path runs at the end of the same tick; the queue survives `/reload` | bytecode (`javap`, 26.3 client jar): `MinecraftServer.tickChildren` calls `ServerFunctionManager.tick` before `ServerLevel.tick`; `ServerLevel.tickTime` raises the game time, then `TimerQueue.tick`; `ScheduleCommand` adds to `getGameTime()`; `TimerQueue` is `SavedData`, `FunctionCallback` keeps the function id and looks it up when it fires. Lane ZV probed the same on the real server (`zv_progress.md` 6) |
| the two sound ids exist | bytecode: string constants `block.wool.fall`, `entity.player.small_fall` in `net.minecraft.sounds.SoundEvents` |
| a passenger follows a `tp` of its vehicle; `rotate` on a rider | real server (this probe; lane ZV's probe) |
| the other beat clips are unchanged | regeneration: of the files that existed, only the nine guard lines, `init` and `compiled_clips.json` differ (`git diff --stat`) |
| the look of the motion | read only: the offline strips (`review/d/*.jpg`; every kind was rendered and looked at) — not the client |

## Gates (final tree)
Run on commit 38d4d8ab2 (the tree this file was added to; this file is the only later change), suites from a copy of
`tools/dev/sim` outside the datapack, pack copy `$S/rp_dmotion`.

| gate | result |
|---|---|
| regeneration, the full chain of `z_brief.md` 1 + `build_minimap.py`, twice | exit 0 both; tree clean after each (0 changed files); pack hash 5cddb65ac42cf475ae9f363ef69efc05db09494d both times (= `$S/rp_rel7`), 4 975 files |
| pack files added / changed | none (`diff -rq $S/rp_rel7 $S/rp_dmotion`: 0 lines) |
| `python3 tools/check_mboss_pack.py` | 0 problem(s) |
| `python3 -I tools/dev/rplint.py $RP` | 0 problem(s) |
| `python3 -I tools/dev/atlas_px.py $RP` | 13 109 184 px (13.109 M ≤ 13.2 M), 1 510 sources |
| loadcheck (real 26.3 server) | `0 function load failure(s)`, `Done (` in the log |
| `hr/tests/ident_hr.py` | ALL IDENT_HR CHECKS PASSED (group `round D motion`) |
| `hr/tests/test_cam.py` | ALL TEST_CAM CHECKS PASSED |
| `hr/tests/test_seq.py` | ALL TEST_SEQ CHECKS PASSED |
| `hr/tests/test_vi.py` | 208 / 208 |
| `hr/tests/test_wi.py` | 220 / 220 |
| `hr/tests/test_body.py` | 329 / 329 |
| `hr/tests/test_flow.py` | 40 / 40 |
| `cb/tests/test_cb.py` | 418 / 418 |
| `cb/tests/chainparry.py` | 117 patterns, 624 / 624 perfect, exceptions 0 |
| `cb/tests/test_follow.py` | 31 / 31 (its static list of `ride/late` schedulers and its cost bounds unchanged) |
| `cb/tests/test_death_pose.py --rp=$RP` | 94 ok, 0 failed |

An earlier regeneration (before the last commit) moved `build_rift.py`'s two lines above mine under the `조절 지점` anchor in
`load`; that order is committed and both runs above leave it alone.

## What only a person in the game can check
- Whether it reads as a person giving out and not as a bow: the weight of the fall onto the knees, the 「툭」 of the head, the
  rebound. Per character: the spear / scythe, both of 스커크's swords, the halberd, the held sword, the empty hands.
- The first two ticks: the blend out of an attack, a dodge, a run — and the weapon, which **snaps from the back into the hand**
  when it was sheathed (see Decisions).
- The knee sound against the sequence's own sounds (loudness, tone).
- Smoothness of the head drop on the client (one frame a tick, 1-tick interpolation) and of a rebuild (a reload or a character
  swap in the middle: the rig is killed and built in one tick — it should not blink).
- The catalysts of 로노바 · 네페르 beside a kneeling body (they are not part of the pose).

## Not verified
- Nothing ran on a client. The picture is the offline rasteriser's, with the pack's models.
- On the real server the driver itself (`death/run`: it selects the real player) and the sound did not run — no player can
  join. `death/on`, `death/tick` and everything under them, `pose_off`, the rebuilds and the frames did. The clip's blend out
  of a running clip was run in the simulator only.
- The held sword's floor check uses a band over the sprite, not the sprite.

## Deviations from the brief
- None in the motion. Beyond "loco / idle / hit reactions / beat clips do not take the rig back" two more entries return while
  the pose is on: `beat/wglow_on` and `beat/tint_on` (the beat's clock calls the glow directly).
- `pose_on` turns the avatar (`rlk_av`) to the heading the rig shows at tick 0 (else the body would snap to the mannequin's yaw).
- `uninstall` gets `schedule clear` for the driver in addition to the objective removals.
- The suite's `floor` section needs `--rp=<pack>` (the part and weapon models are in the pack); without it that section fails
  with a line that says so.

## Decisions left to the lead
1. **A sheathed weapon** (no attack for 5 s before dying) is put into the hand at tick 0 without the draw sparkle — it jumps
   from the back to the hand in one tick. The alternative is a second clip set with the weapon left on the back (its floor
   check is not done: a spear on the back of a kneeling body may reach the floor).
2. **The knee sound** — the two ids and volumes above are a first choice by ear-less reasoning (a soft, low thump).
3. **로노바 · 네페르's catalysts** keep doing what `char/**` makes them do while the body kneels (lane DM does not own them).
4. Observation, not changed: `char/cine/hide` sets `view_range` 0 on `rlk_pm` and `rlk_pl`, `char/cine/stop` restores only
   `rlk_pm` — a stand-in rig that exists across a cutscene actor stays hidden. If the death sequence ever uses the cutscene
   actor for a mannequin character, it would hide the pose.
5. `rlk:tick` line 40 removes the whole view while the player is offline; on return the pose is rebuilt at its frame on the
   new avatar (tested: "the avatar gone / back").

## README lines the lead should change
- 0-4 (the generator table, `build_player_rig.mjs` / the beat pipeline): the clip `death` of `player_motion/beat/clips.json`
  → `char/motion/clips/<char>/death[_i]`, `char/motion/lite/k/*`, the runtime `char/motion/death/*`; the clip options
  `contact`, `marks`, `blade: {rest, lift, max}`, `roll`; the generator checks `#dmKnee` / `#dmHead` / `#dmLen tmp` in `load`.
- The player-motion chapter (runtime): the death pose has its own state (`dmOn`, `dmT`, `dmKind`, `dmChar`) and its own driver
  (`death/run`, scheduled every tick while `#on dmOn` is 1); while `dmOn` is 1 the nine entries above return first; contract
  functions `player/death/pose_on` / `pose_off`; every way out of death calls `pose_off`.
- The tuning-points list (`load`의 조절 지점): `#dmKnee` / `#dmHead` / `#dmLen tmp` are published values of the clip, not knobs.
- Test list: `tools/dev/sim/cb/tests/test_death_pose.py <datapack> --rp=<pack>` (sections `static floor timeline start hold off
  sched dev cost`, `--report`).
- `ident_hr.py`: group `round D motion`; `test_cam.py` D1 reads the `round D` groups.

## How to run
```
SIM=<S>/cb/dm_sim; rm -rf "$SIM"; cp -a roguelike/tools/dev/sim "$SIM"      # + the path rewrite of sim/README 1 (way B)
cd "$SIM/cb/tests" && python3 test_death_pose.py <worktree>/roguelike --rp=<pack> [section ...] [--report]
# the strips (after: node tools/build_player_rig.mjs --datapack . --resourcepack <pack> --beat-debug-dp <dbg>)
cd "$SIM/cb" && python3 -I beat_sheet.py --dbg <dbg> --rp <pack> --char arle --clip death --view right,iso --cols 5 \
    --width 640 --extent 1.45 --ticks 0,5,9,12,15,18,20,22,24,26 -o death_arle.jpg
```
The probe: `<S>/dm/probe/run.sh <worktree>/roguelike` (scratch; its pack `<S>/dm/probe/pack`, the log `<S>/dm/probe/srv/probe.log`).
