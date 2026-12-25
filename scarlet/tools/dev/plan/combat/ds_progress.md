# Round D, lane DS — the death sequence (progress and hand-over)

Branch `wip/d-seq` (from `origin/wip/d` 1dff24386). Contract: `d_brief.md` 0, 1, 2, 4, 5 and `z_brief.md` 0, 1.
Lane DM's side (the motion behind `player/death/pose_on` / `pose_off`) is on `wip/d-motion`; this branch carries the lead's
two comment-only stubs. A trial merge of the two branches is clean and was tested (section 8).

- [x] the player is not killed at health 0: `player/die` → `player/death/start`
- [x] the fade through the title slot (pack generator `tools/build_fade.py`), the death room, the two buttons
- [x] 돌아가기 = the old consequence of dying, in the old precedence, behind a second fade
- [x] guards (nothing reaches the dead body or its inputs), the edge cases, `load` / `uninstall`
- [x] suite `tools/dev/sim/dt/test_death.py` (simulator), `tools/dev/sim/dt/real_death.py` (the real 26.3 server)
- [x] gates (section 9)

## 1. What happens (ticks; T 0 = the tick the health reaches 0 and 로노바's revive does not take it)

| T | what | where |
|---|---|---|
| 0 | `dead 1`, `curHealth 0`, **no `kill`**; `dthP 1`. Dodge move / crouch / after-image, step, sprint view ended; 로노바's downed state folded if she was down; the selection space closed if the player was in it. F5: the avatar `Invulnerable:1b`, stopped, pinned to its x / z. Developer mode: the player himself is locked (movement speed and jump strength × 0, knockback resistance + 1). `pose_on`. One low sound. The title slot is cleared and belongs to the sequence from here | `player/die`, `player/death/start` |
| 0 – 24 | lane DM's kneel (their clock; knees 12, head 22, end pose 26) | `pose_on` |
| 20 – 50 | the screen darkens: `title times 30 60 0` + the black glyph. Start = `#dmHead − #dthFadeBf` when lane DM's `#dmHead tmp` is in `load` (22 − 2 = 20), else `#dthFade` | `p1`, `fade_dark` |
| 50, 52 | full black re-armed (`times 0 26 0` + the glyph) so that the move can never show | `fade_hold` |
| 52 | under black: the death spot is remembered (`rlk:death ret`), the player is taken off the seat and moved to the room, the avatar is put in the middle (no gravity, no `rlk_body` tag), the room's UI is drawn. (12-24f) The view turns to the pointer's middle here, 6 ticks before the pointer is seen: a look the client sent before that comes in late and must not count. `dthP 2` | `enter`, `player/ptr/on` |
| 58 – 70 | the black lifts: `title times 0 0 12` only (on a showing title this restarts its fade-out from full) | `fade_lift` |
| 58 – | (12-24e) the pointer appears in the middle and moves as the view turns; the picture itself stands still. No crosshair | `player/ptr/tick`, `show` |
| 70 – | the button reacts (12-24e: from the last tick of the lift; before: 80): hover (scale 1.6 → 1.85 over 2 ticks, brighter plate, a tick sound), click | `ui_tick`, `click` |
| press | 각성: deny sound + the actionbar line `아직 준비 중입니다`; nothing else changes | `awaken` |
| press | 돌아가기: `dthP 3`, a soft sound, `times 10 40 0` + the glyph (black in 10 ticks) | `back` |
| press + 12 | under black: room entities removed, `pose_off`, the avatar the body again, then **`player/on_respawn`** (the function a vanilla respawn runs: health, elements, shield, `player/hook_respawn`), then `times 0 3 15` + the glyph: the lobby fades in over 15 ticks | `finish` |

`player/hook_respawn` keeps its precedence: a 나루카미 test → `boss/raiden/test/defeat`; a boss test → `mboss/test/defeat`; a run →
`run/fail`; and new, only on this path (`#dthFin tmp 1`): none of them → `lobby/go` (a death in the lobby or in a test fight of
`cm/test`; a vanilla respawn already stands at the lobby's spawn point and does not take this line).

The run is not touched before 돌아가기: bosses and mobs pause on `dead 1` as before, the room, doors, zones and `#active room`
stay (suite: the whole run state at T 60 and T 150 equals T −1).

On this path `run/fail` does not put up its big 「런 실패」 title (the five title lines are behind `unless score #dthFin tmp
matches 1`); its chat line stays. The big titles of the two test-defeat functions are sent as before but the fade's own title
replaces them in the same tick (they share the one title slot) and `finish` clears the subtitle: on this path they are not
seen. `boss/raiden/test/defeat` has a chat line and it stays; `mboss/test/defeat` has none. See section 11, decision 3.

### Constants (`load`, after the lobby block)
`#dthFade 20` · `#dthFadeBf 2` · `#dthFadeN 30` (the darkening's longest length; it always ends by room − 2) · `#dthRoom 52` ·
`#dthLift 58` · `#dthLiftN 12` · `#dthBtn 70` · `#dthOut 10` · `#dthOutH 2` (ticks of full black before the result) ·
`#dthIn 15` — all on `tmp`. `player/death/cfg` derives the rest at T 0 (`#dthF0`, `#dthFN`, `#dthBk`, `#dthLiftE`, `#dthHold`,
`#dthFinT`). Suite: other values move the timeline; `#dmHead 30` moves the fade start to 28.

State: objectives `dthP` (1 kneeling in place · 2 the room · 3 returning), `dthT`; `#dthOn tmp` (1 = somebody is in the sequence;
the one line in `rlk:tick` runs only then; 2 = a `/reload` came, resolve), `#dthFin tmp` (1 only inside `finish`), `#dthHov tmp`
(the button under the crosshair; 12-24e: 1 = the pointer is on it), storage `rlk:death` (`ret` the death spot, `pin` the avatar's x / z, `f` the fade's macro).

Sounds (vanilla, quiet): T 0 `block.beacon.deactivate` 0.3 / pitch 0.55; hover `block.note_block.hat` (the pack's `snd/f413`);
각성 `block.note_block.bass` (through `char/deny`); 돌아가기 `block.portal.trigger` 0.25 / 2.0 (`snd/f412`). Lane DM adds the knee thud.

## 2. The fade — technique and the bytecode behind it

A `title` whose text is one glyph: font `rlk:fade`, U+E110, an 8 × 8 opaque black cell scaled to 2048 font units, colour white,
`shadow_color 0`. `title … times <in> <stay> <out>` makes the client blend it per frame. No entity, no effect, no shader.

Facts read with `javap -c -p` from the 26.3 client jar (outputs kept outside the repository; class names as in the jar):

| fact | where |
|---|---|
| the title is drawn scaled × 4 around the screen's middle at (−width / 2, −10) in `ARGB.white(alpha)`; alpha = 0 → 255 over the fade-in ticks, 255 → 0 over the fade-out ticks, with the partial tick; no cut-off at low alpha | `Hud.extractTitle` |
| `setTitle` restarts the clock (`titleTime = in + stay + out`); `setTimes` on a showing title also sets `titleTime = in + stay + out` — so `times 0 0 12` alone starts a 12-tick fade-out from full, with no new title packet | `Gui.setTitle`, `Gui.setTimes` |
| `clearTitles` nulls title and subtitle | `Gui.clearTitles` |
| the title layer is above the crosshair, hotbar, bossbars, sidebar and actionbar; chat and the tab list are above it | `Hud` layer order |
| a bitmap provider scales by `height / cell height`; the codec has no upper bound for `height`, only `ascent <= height` | `BitmapProvider$Definition`, `BitmapProvider` |
| a glyph cell over 256 px does not fit an atlas page (the missing glyph is used) — the cell is 8 px | `FontTexture` (SIZE 256), `GlyphStitcher` |
| top of the glyph = y + 7 − ascent, bottom = top + height, right = left + width | `GlyphBitmap`, `BakedSheetGlyph$GlyphInstance` |
| off the seat with `camera_distance` 0 the camera sits at the entity's eye in every perspective | `Camera.alignWithEntity` |
| `tp @s X ~ Z` zeroes the x / z velocity and keeps y (only relative axes keep their delta) | `TeleportCommand.getRelatives`, `PositionMoveRotation.calculateAbsolute` |

With ascent 1021 the quad is −1024 … +1024 title units in both axes = ±4096 GUI pixels around the screen's middle (an 8K screen
at GUI scale 1 is ±3840 × ±2160).

What the black covers and what it does not: everything of the HUD below the title layer and the world; **chat and the tab
list stay on top** (the client draws them above titles). The pack's HUD lines (actionbar) are blanked at T 52 and held off in
the room (`hudHold`); bossbars and the minimap were already hidden while `dead`.

## 3. The room

Black concrete box x 113 … 127, y 188 … 202, z 0 … 10 (chunk 7, 0 — inside the lobby's `forceload add 80 14 134 64`, far above
the lobby's own blocks), built on first use by `player/death/room_build`, removed by `room/remove` and `uninstall`.

- the player: 120.5 195 3.5 on a one-block pillar, facing south (yaw 0, pitch 0), barriers around and above (he can look, not walk)
- the avatar: 120.5 196.0 7.8, yaw 180 (towards the camera), `NoGravity`, `Invulnerable`; three `light[level=15]` blocks at 120 196 … 198 7
- the wall plane z 9.92 (text displays, yaw 180, full bright): title `사망했습니다!` bold `#E0483C` at 120.5 198.8, scale 2.6;
  각성 (`#8FC1FF`) at x 121.8 and 돌아가기 (`#F0F0F0`) at x 119.2, y 194.21, scale 1.6, dark plate; hovered: scale 1.85, brighter plate
- hit test: three markers a button, a ray from the eye (0.2 steps from 5 to 8.4 blocks, radius 0.46)
- developer mode: one `interaction` (120.5 194.6 6.0, 3 × 4) takes the click, because that mode has no input shield (12-24e: 120.5 194.6 3.5, around the eye, in every mode: a click counts wherever the view looks)

The picture from the eye (120.5, 196.62, 3.5), angles up positive: title 18.8° … 23.8°; the avatar's feet −9.2°, the kneeling
top about +10°, standing top +17°; buttons −21.0° … −16.5°, 11.45° left and right of the middle. It is the same for every camera
setting (distance 2.5 / 3.5 / 4.5 × sensitivity, first person): the player is off the seat and `camera_distance` is 0 there, so
the camera is at his eye (bytecode, above). At a vertical FOV under about 50° the title and the buttons are outside the
screen until the player looks up or down (he can).

12-24e: the picture is always 70 degrees high and stands still; the view moves the pointer. The pointer stops at the edges of a 16:9 window. The
commands do not know the window: in a narrower one the pointer stops at the picture's edge as well, but the way back begins with up to 10 degrees
(16:10) or 26 degrees (4:3) of turning before it moves. With the option "Invert Mouse Y" it goes against the hand up and down, as the view does.

## 4. Guards — what was added outside `player/death/**` and why

Owned files: `player/die` (no `kill`; returns when `dthP ≥ 1` or when the player is already dead outside the sequence;
`char/motion/cleanup` only on 로노바's revive line, so that `pose_on` starts from the pose shown — lane DM's note in
`dm_progress.md` 2), `player/health_tick` (one line: in the sequence → `player/death/hp_hold`: health stays 0, vanilla damage
is healed back, a real vanilla death is handed to the old path), `player/hook_respawn` (the lobby line), `run/fail` (the title
condition). `player/health_calm`, `player/on_respawn` unchanged.

Single lines elsewhere (each with a `# round D (레인 DS)` comment):

| file | line | why |
|---|---|---|
| `tick` | `if #dthOn 1.. → player/death/tick` | the sequence's clock; nothing runs while nobody is dying |
| `view/tick` | `dthP 1.. → return player/death/view` | phase 1: the seat is kept, no movement / aim / hit detection; the room: the seat of `player/death/seat`, no crosshair (12-24e; before: no seat, crosshair only) |
| `combat/on_attack` | `dthP 1.. → return player/death/click` | a left click does nothing but press a room button |
| `combat/rclick_do` | `dthP 1.. → return 0` | no dodge, skill, burst, map |
| `lvup/toggle` | `dthP 1.. → return 0` | no G menu / Shift+F |
| `player/take_damage` | `dthP 1.. → return player/death/hit_void` | no hit: no judgement, damage, element; the hit's context is cleared |
| `player/hurt_elem` | `dthP 1.. → return 0` | no reaction damage |
| `player/heal` | `dthP 1.. → return 0` | health stays 0 (also before the items' heal hook) |
| `room/fall/player` | `dthP 1.. → return player/death/fall` | a fallen body over a hole goes to the safe spot without damage |
| `cm/world` | `#cmDown 1` when a player has `dthP 1..` | custom mobs fold their charges and stand, as when the player is down |
| `combat/healorb_tick`, `combat/gold_tick` | `#dthOn 1.. → return 0` | orbs and gold stay where they are (they would fly to the fallen body) |
| `room/remove` | clears the room's box unless somebody is in it | the box does not outlive the lobby's reset |
| `load` | objectives `dthP`, `dthT`; the ten constants; `#dthOn 1 → 2` | section 1; a `/reload` mid-sequence is resolved |
| `uninstall` | `player/death/uninstall`; the two objectives removed | players in the sequence are revived and sent back, the room removed |

Audit of what reads `dead` / `rlk_body` on the tick path — covered by guards that were already there (read, and the suite's
`locked` checks): the chapter-boss engine and 나루카미 pause and hide their bars, the camera hold lets go (`mboss/cam/release`
skips its `back` when dead; `player/death/view` keeps the seat), knockback, the F key, the swing, the beat clock, the map (closes
through `view/map_tick`), the level-up sneak tap, the minimap, the burst camera, the right-click hold (`player/def/rc` drops it
when dead). Phase 1 leaves the avatar tagged `rlk_body` (it is the state the old dead player had until the respawn, plus
invulnerable and pinned). In the room the avatar has **no `rlk_body` tag**: followers, item procs and custom mobs find no body
and do not come to the room (`cm/world` returns at its no-body line; bosses are paused by `dead`). Item hooks were not touched.

## 5. Edge cases — what was decided

| case | decision |
|---|---|
| death during a boss's camera hold / locked cutscene (`mboss/cam/hold`: spectator on the live camera, e.g. `boss/scarlet/ult/fatal`) | the boss pauses on `dead`, its camera request stops and `rlk:tick` releases the hold in the tick of the death (without `mboss/cam/back`: a dead player's place is not the hold's); the next tick `player/death/view` has the player on the seat over the fallen avatar again; then the sequence as anywhere else (suite: `hold`). 나루카미 has no hold of her own (`rdCam` is a leftover that only releases) |
| death in the selection space (reaction damage) | the space is closed at T 0 (`pk_cut`), the sequence runs at the body |
| death on the map screen | the map closes through its old `dead` guard (`view/tick` reaches `view/map_tick` before the sequence's line; `map_tick` → `map_close` when dead). Read only: the simulator has no map room, and the map cannot be opened in combat |
| 로노바 | the first health 0 on a map is her revive, as before (no sequence). A death signal while she is down (the chapter boss's loss) folds the downed state and starts the sequence |
| developer mode | the same timeline; the player is the body, locked by attribute modifiers `rlk:death`; in the room one interaction takes the click; 돌아가기 / leaving restores the `rlk_safe` marker |
| a second death signal | ignored (`player/die` returns while `dthP ≥ 1`; real server: `Function rlk:player/die returned 0`) |
| a death signal on the vanilla death screen | ignored (`dead 1` outside the sequence) |
| a real vanilla death (`/kill`, the void) in any phase | the sequence is dropped at once (room entities, pose, lock), the old path follows: death screen, respawn, `player/on_respawn`, `run/fail` with its big title |
| `/reload` in any phase | resolved on the next tick to 돌아가기's result (`load` turns `#dthOn` 1 into 2) — never a black room without buttons |
| leaving the game in any phase | resolved the same way at the next join (`rlkLeave`) |
| `rlk:fix` / `player/init` (alive again from outside) | `player/death/leave`: the sequence is dropped; from the room the player and the avatar go back to the death spot, alive, the run going on |
| `run/stop`, `rlk:reset` | in the room: resolved (the player is not left there); in phase 1 the sequence goes on where the player was put |
| the room's chunk not loaded (a world without the lobby's forceload) | the room is skipped: 돌아가기's result at T 52 |
| the room's UI killed from outside | drawn again on the next tick |
| the avatar gone at T 52 | no death spot is remembered; a later `leave` goes to the lobby |
| two players | the pack is built for one; two dying players would share the one room and the one `#dthHov` — not handled |

The future 각성: `player/death/awaken` is the only place to change — pay, set `curHealth`, set `dead 0`, call
`player/death/leave` (it puts the player and the avatar back at the death spot and gives the view back). The comment in the
file says the same.

## 6. Pack files and the generator

`python3 tools/build_fade.py --resourcepack $RP` — new; idempotent (fixed bytes). It writes two files and touches no other:

- `assets/rlk/font/fade.json` (new)
- `assets/rlk/textures/font/fade/black.png` (new; 8 × 8, sha1 b519f341…)

Place in the regeneration order: anywhere among the `--resourcepack` generators (it reads nothing; nothing else writes its
files). The lane ran it after `build_combat_fx.py`. `diff -rq` of the base pack copy against the lane's copy shows these two
files only (section 9). Nothing in the datapack is generated by this lane: every `player/death/*` file is hand-written.

## 7. The suites

**`tools/dev/sim/dt/test_death.py <roguelike> [--only a,b] [-v]`** — lane ZE's simulator, the whole `rlk:tick`; run from a copy
of `tools/dev/sim` outside the datapack as every suite. Sections: `timeline` (a forced death in the lobby: every title command
at its tick, the room, hover, both buttons, the constants), `room` (a room fight with mobs alive: nothing changes the player
for 51 ticks under hits / heals / clicks / keys; the run state at T 60 and T 150 = T −1; 돌아가기 → `run/fail` without the big
title), `boss` (a boss test → `mboss/test/defeat`; the same fight in a run → `run/fail`), `raiden` (→ `boss/raiden/test/defeat`
first), `dev`, `vanilla` (`/kill` without and in each phase; a death signal on the death screen), `reload` (`rlk:load` and a
relog in each phase), `outside` (`rlk:fix`, `run/stop`, `rlk:reset`, UI killed, the selection space, 로노바, a rig character out
of a running attack clip), `hold` (a death inside a boss's camera hold), `pose` (only when lane DM's motion is in the tree), `cost`.

**`tools/dev/sim/dt/real_death.py <roguelike>`** (`RLK_DEV` set; about 2 minutes; takes the profiling server and its lock) —
the headless protocol player of `tools/dev/prof` plays the sequence on the real 26.3 server: two sessions, console samples
taken in one tick each, the title packets printed with their client tick.

## 8. How each claim was verified

| claim | how |
|---|---|
| not killed: `dead 1`, `curHealth 0`, vanilla health full, no death screen | **real server**: `data get … Health` 1024.0 through the sequence; the client got no `player_combat_kill` and no `set_health 0` in any sequence (one for each of the two real `/kill`). Simulator: timeline |
| the timeline | **real server**, title packets of a death (client ticks after the clear): +20 `times 30 60 0` + glyph, +50 and +52 `times 0 26 0` + glyph, +58 `times 0 0 12` alone, +72 the first crosshair title; 돌아가기: `times 10 40 0` + glyph, 12 ticks later `times 0 3 15` + glyph. Simulator: every tick exactly |
| what the fade looks like (alpha ramp, size, layer) | **bytecode only** (section 2); nobody saw it |
| nothing reaches the body after T 0 | simulator (`room`: 51 ticks of hits, reaction damage, heals, a second death signal, clicks, right clicks, Shift+F, the map key, movement keys — no score of the player changes but clocks; a pushed avatar is put back within the tick). **Real server**: `damage` on the avatar → `Target is invulnerable`, its health and place unchanged, the second `player/die` returned 0 |
| the run is untouched until 돌아가기 | simulator (`room`, `boss`): scores, zones, doors, mobs and their health, the boss's body and health |
| 돌아가기's four outcomes, the precedence, no big 런 실패 title | simulator (`timeline` lobby, `room`, `boss`, `raiden`) |
| the room's entities, blocks and texts are accepted by the game at run time | **real server**: three text displays with their texts, six markers, the box, the light, the avatar's NBT (place, yaw 180, `NoGravity`, `Invulnerable`, no `rlk_body`) |
| hover and click | **real server**: looking at each button sets `#dthHov` 2 / 1 and lights its plate only; between them 0 and a click does nothing; 각성 changes nothing; 돌아가기 → alive in the lobby, the avatar the body again, the player on its seat. Simulator: the same, the 4-tick debounce, no click before T 80 |
| developer mode | **real server**: no avatar, movement speed 0 / jump strength 0 / knockback resistance 1 while dying, the room, the click through the interaction, the modifiers gone after. Simulator: dev. The lock itself (a client that cannot walk at speed 0) was **not** seen: the headless player never moves |
| a real `/kill` in the room, the respawn | **real server** and simulator |
| a death signal on the vanilla death screen | **real server** and simulator |
| `rlk:fix` in the room | **real server** (alive at the death spot, on the seat) and simulator |
| leaving the game in the room | **real server** (second session: alive, out of the room, no room entity) and simulator (each phase) |
| `/reload` in each phase | **simulator only** (`rlk:load` + ticks). On the profiling server `/reload` itself fails — see section 10 |
| the death motion under the sequence | simulator, on a **trial merge** with lane DM's branch (67abeec79; merged in memory, pushed nowhere): `test_death.py` all sections incl. `pose` (out of a running attack clip and for a mannequin character: the pose is on from T 0, the rig rides the avatar into the room and shows frame 26 until 돌아가기 / `rlk:fix` / a real death; the fade starts at 20 = `#dmHead` − 2), lane DM's `test_death_pose.py` with their pack, and on the **real server** the loadcheck and `real_death.py` (which does not look at the rig) |
| the cost | simulator: lobby idle 1057.2 commands a tick against 1054.2 on the base tree (+3: the lines in `tick`, `view/tick`, `player/health_tick`); `player/death/tick` inclusive 16 a tick while kneeling, 126 in the room, 77 while a button is under the crosshair (the ray ends early); the room as a whole is cheaper than the idle lobby (756 against 1048: the view and the HUD rest) |
| loads on the real server | loadcheck: 0 function load failures |

## 9. Gates (the final tree)

Run on the final tree (the datapack as of commit c22027e21; later commits change this file only). The commands:

```
RP=<pack copy>
node tools/build_scarlet_rig.mjs --resourcepack $RP && python3 tools/build_mboss_hr_fx.py --resourcepack $RP && \
python3 tools/build_bossbar.py --resourcepack $RP && python3 tools/build_combat_fx.py --resourcepack $RP && \
python3 tools/build_fade.py --resourcepack $RP && node tools/build_player_rig.mjs --datapack . --resourcepack $RP && \
python3 tools/build_player_audio.py && python3 tools/build_blank_tex.py --resourcepack $RP && \
python3 tools/build_minimap.py --resourcepack $RP && bash tools/dev/regen_all.sh . --mobs && \
python3 tools/build_mboss_bf_fx.py --skip-rp && python3 tools/build_mboss_fg_fx.py --skip-rp          # twice: tree clean, same pack hash
python3 tools/check_mboss_pack.py; python3 -I tools/dev/rplint.py $RP; python3 -I tools/dev/atlas_px.py $RP
RLK_DEV=<dev> bash tools/dev/loadcheck.sh . <tag>
```

| gate | result |
|---|---|
| regeneration twice | exit 0 both times; tree clean after each (0 changed files); pack hash `d73eee88c144666ea0552abbb7911e03c6ca56ab` before, after the first and after the second |
| `diff -rq` base pack copy / lane copy | only `assets/rlk/font/fade.json` and `assets/rlk/textures/font/fade/` (the two new files) |
| `check_mboss_pack.py` | 0 problem(s) |
| `rplint.py` | 0 problem(s) |
| `atlas_px.py` | 13 109 184 px (13.109 M ≤ 13.2 M; unchanged — the lane adds no item texture) |
| loadcheck (real 26.3 server) | `0 function load failure(s)`, `Done (` in the log |
| `dt/test_death.py` | 305 checks, 0 failed (timeline 56, room 25, boss 26, raiden 7, dev 14, vanilla 30, reload 56, outside 77, hold 12, pose 0 — stubs —, cost 2) |
| `dt/real_death.py` (real server) | 34 checks, 0 failed |
| `hr/tests/ident_hr.py` | ALL IDENT_HR CHECKS PASSED (group `round D seq`) |
| `hr/tests/test_cam.py` | ALL TEST_CAM CHECKS PASSED (D1 reads the `round D` groups; D2 knows the one line in `rlk:tick`) |
| `hr/tests/test_flow.py` | 40 / 40 |
| `hr/tests/test_body.py` | 329 / 329 |
| `hr/tests/test_wi.py` | 220 / 220 |
| `hr/tests/test_vi.py` | 208 / 208 |
| `hr/tests/test_seq.py` | ALL TEST_SEQ CHECKS PASSED |
| `cb/tests/test_cb.py` | 418 / 418 |
| `cb/tests/chainparry.py` | 117 patterns, parryable hits 624 / 624 perfect, exceptions 0 |
| `it/tests` | not run: no item hook is touched |
| trial merge with lane DM (67abeec79), not pushed | merges without a conflict; loadcheck 0 failures; `dt/test_death.py` 338 checks, 0 failed (pose 33); lane DM's `cb/tests/test_death_pose.py --rp=<their pack>` 94 ok, 0 failed; `dt/real_death.py` 34 checks, 0 failed (the pose itself was not sampled on the real server) |

## 10. Found on the way (not this lane's to fix)

- **`/reload` on the 4 GB profiling server runs out of heap** (`java.lang.OutOfMemoryError: Java heap space` in the reload's
  worker threads, the server hangs for minutes) — with this branch **and with the base tree** (`origin/wip/d`, 55 006 functions),
  with and without a player. A fresh start loads the same pack in 4 GB without trouble (loadcheck). So `/reload` on a live
  server needs more heap than a start; how much was not measured. The loadcheck gate does not see it.
- `build_rift.py` keeps its two lines first under `# ===== 조절 지점 =====` in `load`: a block added right under the anchor is
  pushed below them by the next regeneration. Lane DM's block sits right after the rift lines; this lane's sits after the
  lobby block (five lines further down) so that the two branches merge without a conflict.
- The headless player of `tools/dev/prof` never sends `player_loaded`: for 60 ticks after a join or respawn the server treats
  it as invulnerable to everything, `/kill` included (`real_death.py` waits). It also never releases a right click it started;
  the pack then sees the button held and dodges every few ticks (`real_death.py` sends the release).
- The profiling world keeps what earlier sessions left (a dead player, mobs near the spawn): the first sessions of this lane
  died to leftover mobs 100 ticks after the respawn — which was, by accident, the first real combat death played through the
  sequence. `real_death.py` now cleans up before it starts.

## 11. Decisions left to the lead

1. **The avatar is not `rlk_body` in the room.** Chosen so that nothing in the world follows or targets a body 100 blocks away.
   If something must still find the body there, it has to ask for `rlk_av`.
2. **`player/die` no longer runs `char/motion/cleanup` on the sequence's path** (only before 로노바's revive), so the death motion
   blends out of the running clip (lane DM's note). With the stubs the clip is ended by `char/motion/tick`'s `dead` line in the
   same tick (suite: `outside`).
3. **Test defeats**: `mboss/test/defeat` and `boss/raiden/test/defeat` still send their big title (「… 테스트 실패」 / 「로비로
   돌아왔습니다」); the lobby's fade-in title replaces it in the same tick, so it is not seen — the same outcome the brief asks
   for `run/fail`. 나루카미's test keeps its chat line; a mid / chapter / special boss test then says nothing (it never had a
   chat line). If a line is wanted there, it is one `tellraw` in `mboss/test/defeat`, or a title sent after the fade-in
   (about 20 ticks later) — not done: those two files are not this lane's.
4. **Chat and the tab list are drawn above the black.** Nothing in a datapack can change that layer order.
5. **A death in the lobby / in `cm/test`** ends at `lobby/go` (the new last line of `player/hook_respawn`, only on this path).
6. **The timing defaults** are the brief's; all ten are in `load`.
7. **One player.** The room and `#dthHov` are single (section 5).

## 12. What only a person in the game can check

- the fade itself: that the black really covers the whole screen at every GUI scale and aspect, that the ramp is smooth, that
  nothing flashes at T 50 / 52 (the two re-arms) or at the lift
- the move under black: whether chunks and the room's entities are there when the black lifts at T 58 (six ticks), on a slow client too
- the room's picture: sizes and colours of the title and the buttons, the avatar's size between them, the light on the avatar,
  whether the mannequin's body yaw has turned to the camera at once; the hover's feel; whether the first-person hand / held
  item shows in front of the camera (the selection space has the same camera)
- skill visuals that ride the avatar (catalysts, shields, orbs) beside the fallen avatar in the room
- the sidebar and chat during the sequence (they are not hidden)
- the sounds (the low tone at T 0 against lane DM's knee thud; the hover tick; 돌아가기)
- developer mode: that the player cannot walk or jump while dying
- the lobby's fade-in after 돌아가기, and the test-defeat titles (decision 3)

## 13. README lines for the lead (this lane may not edit README)

- 0-4 (build order): add `python3 tools/build_fade.py --resourcepack $RP` (사망 연출의 화면 덮개: RP `font/fade.json` +
  `textures/font/fade/black.png`; 데이터팩에는 쓰지 않음) among the `--resourcepack` generators, after `build_combat_fx.py`.
- 0-8 (suites): `tools/dev/sim/dt/test_death.py` (시뮬레이터) and `tools/dev/sim/dt/real_death.py` (실제 서버 + 헤드리스 플레이어,
  `RLK_DEV` 필요, 프로파일 서버의 잠금을 씀).
- the player chapter (death): 체력 0 = 죽이지 않음. `player/die` → `player/death/start`; 단계 `dthP` 1 쓰러짐 · 2 사망 공간 · 3
  돌아가는 중; 시간표 상수 `#dthFade` · `#dthFadeBf` · `#dthFadeN` · `#dthRoom` · `#dthLift` · `#dthLiftN` · `#dthBtn` · `#dthOut` ·
  `#dthOutH` · `#dthIn`(`load`); 「돌아가기」 = `player/on_respawn` → `player/hook_respawn`(나루카미 테스트 → 보스 테스트 → 런 → 로비).
  진짜 바닐라 사망(/kill · 공허)은 예전 길 그대로. 사망 공간: 113 188 0 … 127 202 10(로비 forceload 안), 엔티티 태그 `rlk_dth`.
- the tunables table: the ten `#dth*` constants (section 1).
- the font table: `rlk:fade` U+E110 (검은 화면 글리프; 셀 8 px, height 2048, ascent 1021); `rlk:death` U+E111 (12-24e: 가상 마우스 포인터; 12-24f: 셀 250 px, height 10, ascent 8, 그림은 셰이더가 고른다).
- the 각성 hook: `player/death/awaken` (지금은 거절음 + `아직 준비 중입니다`).
