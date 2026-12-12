# Round Z, lane ZV (the walk stutter: the body follows the camera) — progress

Branch `wip/z-view` (from `origin/wip/z` 3a01dad1e), worktree `<S>/cb/wt_view`, pack copy `<S>/rp_view` (from `<S>/rp_rel6`;
**unchanged by this lane**: `diff -rq <S>/rp_rel6 <S>/rp_view` prints nothing); `<S>` = the scratchpad of `z_brief.md`. Contract:
`z_brief.md` 0, 1 and 2 "ZV". Scratch `<S>/cb/zv/` (`jp/` the `javap` dumps of the 26.3 classes named below, `py/` the tracker,
the generator patch check and the plots, `probe/` the server probe, `out/` suite logs).

**The answer first.** The stutter is a **position** fault of the body against the camera, caused by how the 26.3 client
interpolates two different kinds of entity. It is **not** a slow server tick, not the avatar's turning (`view/turn`) and not the
gait frames (`char/motion/loco/advance`). The recording does show one more thing that is not the datapack's: about one frame in
seven of the 60 fps recording is a repeat of the frame before (section 1), i.e. the client drew about 51 frames a second while it
was recorded; that makes the whole picture slightly uneven, body and world alike, and this lane cannot change it.

## Steps
- [x] read the brief, README 0, the lanes that built the rig and the follow (`p_progress`, `vp_progress`, `wp_progress`, `yp_progress`)
- [x] 1 the video measured (a head tracker written for it; no guess from stills)
- [x] 2 the client's interpolation of both entity kinds and the server's send rules read from the 26.3 jars with `javap` only
- [x] 3 a model of both, fed with the server's own trace of a walk = `tools/dev/sim/cb/tests/test_follow.py` (31 checks)
- [x] 4 the fix: the rig rides the avatar (generators; `char/motion/**` regenerated; nothing else touched)
- [x] 5 the same fault looked for on the mannequin characters (the stand-in rig fixed; their floating things reported)
- [x] 6 a probe on the real 26.3 server for every server-side fact the fix leans on, and for the cost of the per-tick commands
- [x] 7 the per-tick cost of `view/**` and `char/motion/**` reviewed (numbers; nothing changed: under the brief's 1 % line)
- [x] ident_hr group `round Z ZV`, test_cam D1's prefix tuple (+ `'round Z'`)
- [x] gates on the final tree, push (see "Gates")

## 1. What the video shows (`<S>/cb/v5/in/walk.mp4`, 1920x1080, 60 fps, 1007 frames)
Method: a two-stage template tracker (numpy normalised cross-correlation; stage A quarter resolution, adaptive, finds the head;
stage B full resolution, a fixed template of the head top, sub-pixel, never updated so it cannot drift) gives the head's place in
every frame; frames the tracker was not sure of are dropped, not filled in. The F5 camera rides the avatar, so with a still
camera pitch the avatar has one fixed place on the screen; the head's distance from that place is the body's offset from the
camera. Scale at the avatar: one walking tick of travel, 0.2159 b, is 17 px. Plot: `review/z/zv_walk_offset.png`.

| where | what the body does | numbers |
|---|---|---|
| frame 64, the walk starts | falls behind the camera | 19 px within 3 frames (one tick) = a tick of travel |
| frames 137-226, a straight steady walk (1.5 s) | sits at the camera's place, then drops back and snaps forward | 4 excursions (8 jumps) in 1.5 s; resting state +2.5 px (mean), dropped state +19.7 px (mean); a drop lasts 4-6 frames = 1-2 ticks |
| the same frames, the whole picture | repeated frames | 13 of 90 frames show no motion of the world at all (the frame before again) |

So: the jumps are along the travel, exactly one tick of travel long, 1-2 server ticks long, in a straight walk with no turn and
no jump. That rules out the turning (there is none in these frames) and the gait frames (a pose change does not move the head
17 px back and forth along the travel; the drop length is a tick of travel, not a pose difference). The drops last 1-2 ticks of
50 ms: the server kept 20 ticks a second (a slow server would stretch them, and would move the camera in steps too). The title
bar of the recording says "Multiplayer (3rd-party Server)": real network timing, where a packet now and then arrives a tick late.

## 2. Why: the 26.3 client and server, from the bytecode
Read with the JDK's own `javap -p -c` on the client and server jars (no decompiler). Classes: `Display`,
`LinearInterpolationHandler`, `SteppedInterpolationHandler` (+ `$Step`, `$InterpolationData`), `LivingEntity`, `Avatar`,
`Mannequin`, `Entity`, `ClientLevel`, `ServerEntity`, `SteppedInterpolationTracker`, `PositionPath`, `EntityType(s)`,
`RideCommand`, `RotateCommand`, `TeleportCommand`, `ScheduleCommand`, `TimerQueue`, `MinecraftServer`, `ServerLevel`.

- **A display** moves by `LinearInterpolationHandler` with `teleport_duration` steps (the rig: 1): one target, no queue. A client
  tick without a packet = it stands still; two packets in one tick = only the later one counts.
- **A mannequin** (any living entity) moves by `SteppedInterpolationHandler` (steps = the type's update interval, 2): a queue of
  `Step(position, ticks)`. A packet onto an empty queue starts from the entity's current place; `advance` consumes one step a tick
  and speeds up only while more than two ticks are queued. One packet a tick: the mannequin shows the newest packet. Two packets
  in one tick: one step stays queued (it now shows the packet before the newest). A tick without a packet consumes that step.
  In other words **late packets are buffered** and the mannequin keeps moving evenly.
- **The camera chain** (player on the seat on the mannequin): `ClientLevel.tickNonPassenger` ticks the vehicle, then every
  passenger (`tickPassenger` -> `rideTick` -> `vehicle.positionRider(passenger)`): a passenger is placed from its vehicle **in
  the same client tick**, and drawn between its two last places like any entity. The server sends a passenger no position at
  all (`ServerEntity.sendChanges`: rotation only).
- **The server** sends an entity's move when its update interval comes round (mannequin 2, display 1) **or** when its NBT was
  written (`Entity.load` sets `needsSync`): `view/move` stores the avatar's `Motion` every walking tick, so the avatar is sent
  every tick, with the number of ticks since the last send in the step. Functions run before the entities move
  (`MinecraftServer.tickChildren`: functions, then `ServerLevel.tick`), so a display teleported to the avatar by a function was
  sent the avatar's place of the **tick before**.

Together: the body (11 displays, `tp @e[tag=rlk_pm] ~ ~ ~ ~ 0` every tick from `char/motion/tick`) was always sent a place one
tick old and moved to it by a handler that cannot buffer; the camera followed the mannequin's buffered handler. Depending on
which tick the walk began (the mannequin's first step is 1 or 2 ticks long) the body either trailed the camera by a tick of
travel all the time, or sat on it and dropped back by a tick of travel at every late packet and snapped forward again when two
packets arrived together. The video shows the second case and the start lag. With the sprint (x 2 out of combat) a tick of travel
is 0.43 b.

Also read, because the fix leans on them: a mannequin carries passengers at its height (1.8 standing, 1.5 crouching) times its
scale, every passenger at the same point; `ride <e> mount <vehicle>` has no passenger limit for it; `Entity.teleport` of a
passenger dismounts it, of a vehicle carries the passengers; `rotate` takes **one** entity and does not dismount; `Display`
does not cull when its `width` or `height` is 0; `schedule function ... 1t` issued by a tick function runs at the end of the
**same** server tick (`ServerLevel.tickTime` raises the game time and runs the queue), after every tick function and before the
entities move.

## 3. The model and the regression test (`tools/dev/sim/cb/tests/test_follow.py`)
The test runs the **real** `view/move`, `char/motion/tick` and the scheduled `char/motion/ride/late` in the `cb` simulator
(extended in the test file only: `ride`, `rotate`, `tp` that dismounts / carries, `attribute`, `schedule`, the input predicates,
the avatar's vanilla physics with a floor and a wall) for a 180-tick walk: stand, walk, sprint with the round Y ramp, walk, a 90
degree camera turn, a strafe, a stop, a jump, a wall, stand. The trace (the avatar's place, whether its NBT was written, where
the rig is) feeds a client model that is a line-for-line port of the two handlers and of the server's send rule; frames are
drawn at 3 a tick (60 fps). Packets arrive evenly, or late (seeded: one in eight 40-90 ms late, the rest within 8 ms; 4 seeds),
for both tick parities of the walk's start.

**Pass line** (what a person calls smooth): no frame shows the body more than **0.02 b** from the camera's place (1.6 px in the
user's video) and the offset never changes by more than **0.02 b** from one frame to the next. The same trace with the old
follow must **fail** the line and show the one-tick lag, so the model is not blind.

Body-to-camera offset, blocks (`python3 test_follow.py <datapack> model --report`; picture `review/z/zv_model_offset.png`):

| follow | packets | segment | largest | mean | largest change in one frame | jumps over 0.03 b a run | frames over the line |
|---|---|---|---|---|---|---|---|
| before (`tp`) | even | walk start | 0.216 | 0.108 | 0.072 | 4 | 61 % |
| before | even | walk | 0.216 | 0.108 | 0.000 | 0 | 50 % (one parity 0.216 all the time, the other 0) |
| before | even | sprint | 0.432 | 0.216 | 0.000 | 0 | 50 % |
| before | even | jump | 0.459 | 0.136 | 0.110 | 7 | 53 % |
| before | even | whole walk | 0.459 | 0.096 | 0.144 | 22 | 36.9 % |
| before | late | walk | 0.216 | 0.040 | 0.144 | 18 | 32 % |
| before | late | sprint | 0.432 | 0.125 | 0.288 | 22 | 53 % |
| before | late | whole walk | 0.472 | 0.054 | 0.288 | 108 | 36.5 % |
| **after (riding)** | even and late | every segment, whole walk | **0.000** | 0.000 | 0.000 | 0 | 0 % |

The "before, late, walk" row is the video's steady walk: the body on the camera's place with drops of 0.216 b (17 px) and back.

The test's sections: `static` (no `tp` of a rig display anywhere but `ride/held`; every rig and stand-in rig display summoned at
the rider point with the rider tag and no cull box; `rotate` only on one entity), `walk` (at the end of every tick all 11
displays are passengers of the avatar, 1.8 b over its feet, facing as it does; 아를레키노, 스커크, 나비아), `model` (above),
`hold` (a camera hold and a crouch, section 4), `life` (a new avatar, a character swap, a stray `tp`), `cost`. On this tree
31/31; on `origin/wip/z` 13/31 (it fails `static`, `walk`, `model`, `hold`, `life` as it should).

## 4. The fix: the rig rides the avatar
Option (a) of the brief. A passenger is placed by its vehicle in the same client tick as the camera, whatever the packets do, so
the offset is exactly zero by construction, not by tuning. Option (b) (keep `tp`, same interpolation, predict a tick ahead) is
not exact: a display's handler has no queue, so a late packet still makes it stand and jump, and a prediction is wrong at every
start, stop, turn and wall. (b) would cost one more NBT read a tick; (a) costs what follows.

What changed (generators `tools/build_player_rig.mjs`, its modules `tools/build_player_locomotion.mjs` and
`tools/build_player_beat.mjs`; output `data/rlk/function/char/motion/**` regenerated, 2 328 files changed, 3 new):

- every rig display (`rlk_pm`, 아를레키노 · 스커크 · 나비아) and every stand-in rig display (`rlk_pl`, the mannequin characters'
  body during the beat) is summoned at the rider point `~ ~1.8 ~` with the new tag `rlk_prd` and `width:0f,height:0f` (the old
  cull box 8 x 6 started at the feet; now none), and rides the avatar (`char/motion/ride/on`);
- the rider height 1.8 is taken out of every translation the generators write (23 980 pose lines, each differs only in
  translation y - 1.8, checked line by line: largest error 2.8e-16), so every part is drawn where it was;
- every follow line `tp @e[tag=rlk_pm] ~ ~ ~ ~ 0` (the rig tick, the locomotion and combat ticks, the clip starts, `dash_face`,
  `beat/face`, `lite/tick`, `lite/start_*`) became `execute rotated as <source> rotated ~ 0 as @e[type=minecraft:item_display,
  tag=rlk_pm] run rotate @s ~ 0`: the rig still turns exactly as before (a `tp` would dismount it; `rotate` takes one entity);
- new `char/motion/ride/{on,held,late}`. `ride/late` is scheduled `1t` from `char/motion/tick` (and `lite/tick`, `lite/start_*`)
  and therefore runs at the end of the same tick. It keeps one invariant: **a rig display is 1.8 b over the avatar's feet**.
  Riding gives that while the avatar is a standing mannequin of scale 1. While the avatar is shrunk (a camera hold's veil,
  `mboss/cam/veil_in`: scale 0.0625, the rider point drops to 0.11 b) or crouched (`player/dodge/crouch`, `#dgCr cb 1`: 1.5 b)
  `ride/held` takes the rig off and keeps it at feet + 1.8 by `tp`; when the avatar is normal again `ride/on` mounts it.
  The camera does not move during a hold and the crouch is a few ticks of the mannequin characters' dodge, so the `tp` follow
  there is not seen as a stutter. A rig knocked off by anything else rides again at the end of the same tick;
- the sheath effects that were placed `at` the body display (`sheath/fx_tick`, the stow sound) add `positioned ~ ~-1.8 ~`.

Nothing outside `char/motion/**` reads a rig display's position (checked: the other users take its rotation, test that it
exists, kill it or set `view_range`), nothing runs `on passengers` of the avatar without a tag filter, and the rig has no shadow.
`player/def/beat/**` needed no change (its stretch lines touch only world-side displays).

**The mannequin characters** (루미네 · 클로린드 · 로노바 · 네페르): their body is the avatar itself, the camera rides it, so their
walk cannot show this fault. Their stand-in rig during the beat had it and is fixed with the rest. Their floating things are
displays teleported every tick (`char/navia/sh_tick` `rlk_nvsh`, `char/ronova/ec_tick` `rlk_rnec`, `char/ronova/cat_tp`
`rlk_rncat`, `char/nefer/dw_tick` `rlk_nfdw`, `char/nefer/cat_tp` `rlk_nfcat`): the same fault class, not this lane's paths —
see "Requests".

## 5. Per-tick cost of `view/**` and `char/motion/**`
Simulator counts (an `execute ... run <command>` counts two), 아를레키노, out of combat:

| | standing | standing, idle clip | walking | sprinting |
|---|---|---|---|---|
| `char/motion/tick` before | 103 | 168 | 156 (200 on a gait frame change) | 150 (187) |
| `char/motion/tick` + `ride/late` after | 122 | 187 | 175 (219) | 169 (206) |
| `view/move` (+ `view/turn` 14 when it turns) | 38 | 38 | about 80 | about 80 |

The fix adds 19 a tick: one `rotate` per display where one `tp` moved all 11, `ride/late` (7) and its `schedule`.

Counts say little about time, so the commands were timed on the real 26.3 server (section 6; 500 of each command a tick, 602
entities loaded, base 5.8 ms a tick; in this first run the avatar already carried 12 bare passengers):

| command | time each |
|---|---|
| `scoreboard players add` | below the noise |
| `@e[type=...,tag=...,limit=1]`, `@e[tag=...,limit=1]` | 0 to 1.2 us (a repeated `@e[tag=rlk_av,limit=1]` is not a cost) |
| `data get entity <mannequin> Pos[0]` | 116 us |
| `execute store result entity <mannequin> Motion[0] ...` | 107 us |
| `execute unless data entity <mannequin> {OnGround:1b}` | 130 us |
| `data get entity @s Health 100` | 130 us |
| the old follow: `tp` of 11 displays | 43 us a line |
| the new follow: `rotate` on each of 11 displays | 44 us a line |
| a function like `ride/late` | 11 us |

The commands the fix adds therefore cost about 12 us a tick (0.02 % of a tick), and the server no longer sends 11 position
packets a tick. **But riding has a cost of its own that the command count does not show**: an entity's NBT is written with its
passengers (`Entity.saveWithoutId` saves every passenger under `Passengers`), so every `data get` / `execute store ... entity` /
`if data entity` on the avatar now serialises the 11 rig displays too. Measured with the real rig displays (the summon lines of
`clips/arle/burst/spawn`), the same avatar with and without them riding, two runs each, on a container that two other lanes
were loading at the time (the numbers move by tens of us from run to run):

| 500 a tick | rig not riding (as before round Z) | rig riding |
|---|---|---|
| `data get entity <avatar> Pos[0]` | 72, 78 us | 99, 125 us |
| `execute store result entity <avatar> Motion[0]` | 78, 95 us | 103, 178 us |
| `data get entity <avatar> Health` | 35, 62 us | 108, 127 us |
| `data get entity <seat> Pos[0]` (for scale: an armor stand) | 40, 64 us | 48, 80 us |
| `data get entity <marker> Pos[0]` (for scale) | 5, 10 us | 10, 11 us |
| `tp <marker>` to the avatar | 14, 18 us | 13, 17 us |

So each NBT access of the avatar costs roughly **25 to 80 us more** than before. The pack makes about 7 of them on a standing
tick and about 12 on a walking tick (`rlk:tick` lines 111-112, `view/av_tick`, `loco/observe` x 3, walking: `view/move` x 4,
`view/turn`): the fix adds about **0.2-0.6 ms to a standing tick and 0.3-1.0 ms to a walking tick** (0.4-2 % of a 50 ms tick on
this loaded container; the per-tick NBT traffic on the avatar was already about 0.5 / 1.0 ms before). That is the price of
option (a); the stand-in rig pays it only while a beat plays.

It can be paid back without changing behaviour, and I did not do it (each step alone is under the brief's line of about 1 % of a
tick, the proof needs the vendored simulators and their worlds taught a new marker, and it touches the walk's hand file):
read the avatar's place and yaw through a marker — `execute at <avatar> run tp <marker> ~ ~ ~ ~ ~`, then `data get entity
<marker> Pos[0]` (5-10 us instead of 100-180; the values are the same doubles). That removes 4 avatar reads from a walking tick
in `view/move` + `view/turn` and 2 in `loco/observe` (and `rlk:tick` 111-112, not this lane's), about 0.3-0.7 ms a walking
tick: more than the fix added. `OnGround` could go through an entity predicate (not measured: my probe line for it did not
parse), `Health` has no NBT-free read, the two `Motion` writes have none either. The macros of these trees run on events (a clip
start, a dash), not every tick. See "Requests".

Nothing here supports "the server tick is too slow in the lobby": the functions of these trees cost about 1 ms of a 50 ms tick
on this container, and the video's drops are 1-2 ticks of 50 ms long.

## 6. The probe on the real 26.3 server
A copy of the test server on its own port with a small probe pack (queued on the loadcheck lock; the shared server directory was
not touched; everything it summoned was killed). Server-side facts only — nobody can run a client here.

| fact the fix leans on | result |
|---|---|
| an armor stand and 11 item displays all ride one mannequin | yes; every rider at feet + 1.79999995 |
| the rider point at scale 0.0625 / crouching | + 0.1125 / + 1.5 |
| `attribute <e> minecraft:scale get` | 1.0 at scale 1, 0.0625 with the veil's modifier `rlk:mb_cam` (so `get 1000` is 1000 only at scale 1) |
| `tp` of the vehicle | all 11 riders go with it |
| `execute as <rider> run rotate @s 90 0` | turns it; it stays mounted |
| `execute rotated 45 10 as <rider> rotated ~ 0 run rotate @s ~ 0` | rotation [45, 0] |
| `rotate @e[...] ~ 0` with several entities | refused ("Only one entity is allowed") |
| `tp` of one rider | dismounts that one (10 of 11 still riding) |
| mounting again; mounting a rider that already rides | works; fails harmlessly |
| dismount + `tp ~ ~1.8 ~` | keeps its rotation |
| `schedule function X 1t` from a tick function | X runs in the same tick, after the tick function, before the entity has moved |

## 7. Findings

| id | file / generator | what is wrong | evidence | fix | how verified |
|---|---|---|---|---|---|
| ZV-01 | `char/motion/tick`, `combat_tick`, `loco/tick`, clip `start`s, `dash_face`, `beat/face` (`build_player_rig.mjs`, `build_player_locomotion.mjs`, `build_player_beat.mjs`) | the body is teleported to the avatar's place of the tick before and moved by a handler without a queue, the camera by a buffered one: the body trails by a tick of travel or drops back and snaps | video (section 1), bytecode (2), model (3) | the rig rides the avatar | `test_follow` `static` `walk` `model` `life`; server probe; loadcheck |
| ZV-02 | `char/motion/lite/**` (`build_player_beat.mjs`) | the same for the mannequin characters' stand-in rig during the beat | same code path | the stand-in rig rides too | `test_follow` `static`, `hold` (crouch) |
| ZV-03 | (consequence of the fix) a camera hold shrinks the avatar after `char/motion/tick` in the same tick; a crouching mannequin carries lower | bytecode: rider point = height x scale; probe | `ride/late` at the end of the tick, `ride/held` | `test_follow` `hold` with the real `mboss/cam/veil_in` / `unveil` lines; probe (schedule order) |
| ZV-04 | `char/motion/sheath/fx_tick`, `sheath/stow_marked` | (consequence) effects placed at the body display would sit 1.8 b higher | generator read | `positioned ~ ~-1.8 ~` | line diff of the regeneration |
| ZV-05 | `char/navia/sh_tick`, `char/ronova/ec_tick`, `cat_tp`, `char/nefer/dw_tick`, `cat_tp` | floating displays follow by a `tp` every tick: the same one-tick trail and drops beside a moving character | same mechanism (not measured in a video) | reported only (not this lane's paths) | - |
| ZV-06 | `char/motion/loco/observe`, `view/move`, `view/turn`, `view/av_tick` | 4 (standing) to 9 (walking) NBT reads / writes of the mannequin a tick, 0.5-1 ms | server timings (5) | reported only (saving about 0.5 % of a tick, under the brief's line) | - |
| ZV-08 | (cost of the fix) every NBT access of the avatar | a vehicle's NBT is written with its passengers: + 25-80 us an access, + 0.2-0.6 ms standing / + 0.3-1.0 ms walking a tick | bytecode (`Entity.saveWithoutId`), server timings (5) | reported only; the way to pay it back (place and yaw through a marker) is in section 5 | - |
| ZV-07 | the recording | 13 of 90 frames repeat the frame before (about 51 drawn frames a second) | tracker: no motion of the world between those frames | reported only (the client's frame rate while recording; not the datapack) | - |

## Gates (final tree)
All on the tree of commit 07f0671cb (the commit after it changes this file only).

| gate | result |
|---|---|
| regeneration x 2 in the brief's order (`RP=<S>/rp_view`) | both passes exit 0; `git status` identical before / after each pass; the hash of the changed files identical after both; pack hash `28943ee2289998ae44cdd71a67080e570e98ed2c` before, after pass 1 and after pass 2 |
| pack files changed (`diff -rq <S>/rp_rel6 <S>/rp_view`) | none |
| `python3 tools/check_mboss_pack.py` | 0 problems |
| loadcheck (`loadcheck.sh <worktree>/roguelike zv`) | `0 function load failure(s)`, `Done (1.695s)` in the log |
| `python3 -I tools/dev/rplint.py $RP` | 0 problems |
| `python3 -I tools/dev/atlas_px.py $RP` | 13 109 184 px (13.109 M, limit 13.2 M) |
| `cb/tests/test_cb` | 418/418 |
| `cb/tests/chainparry` | 117 patterns, 624 / 624 perfect, exceptions 0 |
| `cb/tests/test_follow` (new) | 31/31 (13/31 on `origin/wip/z`) |
| `hr/tests/ident_hr` | all passed (group `round Z ZV`) |
| `hr/tests/test_cam` | all passed (D1 with `'round Z'`) |
| `hr/tests/test_seq` | all passed |
| `hr/tests/test_vi` | 208/208 |
| `hr/tests/test_wi` | 220/220 |
| `hr/tests/test_body` | 329/329 |
| `hr/tests/test_flow` | 40/40 |

No existing suite had to be changed apart from the two allow-list lines: none of them asserted the old follow. The suites ran
from a fresh copy of `tools/dev/sim` outside the datapack, as the brief says.

## What only a person in the game can check
Nobody could run the client. The fix is exact by the bytecode and the server side is probed, but these are the client's:
1. Walk, sprint, stop, strafe, jump and run into a wall as 아를레키노 / 스커크 / 나비아, on a remote server: the body stays on
   the camera's place (no trail at a start, no drop-and-snap).
2. The body is drawn at the same height and place as before (the 1.8 b went from the entity's place into the translations),
   lit as before (its light is now sampled at head height instead of at the feet: under a low ceiling or on a slab the body may
   be lit a little differently), and never vanishes at a screen edge (no cull box now).
3. Turning: the body's turn still arrives as a rotation packet and is eased over a tick, as before; it should look the same.
4. A boss intro / execution (a camera hold): in the first tick of the hold and at its release the body does not jump down to
   the feet and back; clips, the beat, the dodge and the cutscenes look as before.
5. 루미네 / 클로린드 / 로노바 / 네페르: the perfect dodge and parry stand-in body follows without a trail, also when the
   dodge crouches.
6. A character swap, a death and re-entry, a room change (the avatar teleported): the body is there at once.

## What I did not get to / could not verify
- No client run: every statement about what is seen rests on the bytecode and the model.
- The client's behaviour with 12 passengers on one mannequin is read from the bytecode (one shared rider point); the server
  side is probed, the drawing is not.
- The per-tick NBT savings of ZV-06 / ZV-08 were measured but not made; the `OnGround` predicate variant was not measured.
  The timings were taken while other lanes loaded the machine: read them as ranges, not as exact values.
- ZV-05 was read, not measured in a video.
- The second user video (fights, the door) is the lead's.

## Deviations
- `tools/build_player_locomotion.mjs` is edited. It is not named in the lane's list but is a module of the rig generator
  (`build_player_rig.mjs` imports it) and writes `char/motion/{tick,combat_tick,loco/**,sheath/**}`, which the lane owns.
- `tools/dev/sim/hr/tests/ident_hr.py` (group `round Z ZV`) and `test_cam.py` (D1's prefix tuple, `'round Z'`) as the brief asks.
- No other suite needed a change.

## Requests to other lanes / the lead
- **The owner of `char/**`**: ZV-05. The floating catalysts / stack icons of 나비아 · 로노바 · 네페르 can ride the avatar the
  same way (summon at the rider point, take 1.8 out of the translation, `rotate` instead of `tp`, re-mount after a hold through
  a line in `char/motion/ride/late` or their own check). Until then they trail a moving character by a tick.
- **The lead, a decision**: ZV-08. Riding makes each NBT access of the avatar dearer (section 5). If that matters, order the
  marker read for the avatar's place and yaw in `view/move`, `view/turn`, `char/motion/loco/observe` and `rlk:tick` 111-112
  (behaviour-identical; it needs the simulators' worlds to hold the marker).
- **The lead**: nothing is needed in `mboss/**` or `load` (the hold is handled from this lane's own scheduled function).
- If a later lane teleports a rig display (`tp @e[tag=rlk_pm...]`), it knocks it off the avatar for that tick; `test_follow`
  `static` fails on such a line.

## README lines the lead should change
- 0-4 (the generator table / `char/` row): `build_player_rig.mjs` also writes `char/motion/ride/{on,held,late}`; the rig and
  the stand-in rig displays carry the tag `rlk_prd` and **ride the avatar** (entity place = feet + 1.8; every generated
  translation has 1.8 taken out). Rule: never `tp` a rig display — turn it with `execute as <display> run rotate @s ~ 0`
  (`rotate` takes one entity); `char/motion/ride/late` (scheduled `1t` by `char/motion/tick`, runs at the end of the same tick)
  takes the rig off while the avatar is shrunk or crouched and mounts it again.
- The chapter on how the avatar is drawn (the lines "아바타가 그려지는 방식" and the player-motion chapter's "런타임"): the same two
  sentences, and the user's report with the cause in one line (a display teleported every tick lags a ridden camera by a tick).
- The effects chapter's keyframe note ("디스플레이는 `teleport_duration` ... 보간"): add that a display which must stay on a
  moving entity the camera rides has to be its passenger; `tp` every tick trails by a tick and jumps on a late packet.
- Test list: `tools/dev/sim/cb/tests/test_follow.py` (sections `static walk model hold life cost`, `--report`).

## How to run
```
SIM=<S>/cb/zv_sim; rm -rf "$SIM"; cp -a roguelike/tools/dev/sim "$SIM"      # + the path rewrite of z_brief 1
cd "$SIM/cb/tests" && python3 test_follow.py <worktree>/roguelike [section ...] [--report] [--json=out.json] [--seed=N]
```
