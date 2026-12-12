# Round Z, lane ZE (engine): progress

Branch `wip/z-engine` from `origin/wip/z` 3a01dad1e (later merges of `wip/z`: the profiling tools, the brief's lane ZR).
Pack copy: `$S/rp_engine` - **no pack file changed** (`diff -rq $S/rp_rel6 $S/rp_engine` is empty after the regenerations).
Sections 1-4 are the profile of the unchanged tree (pushed before any fix, as asked); 5 = what was changed, 6 = after numbers
(simulator and real server), 7 = the effect review, 8 = gates, 9 = what only a person in the game can check, 10 = what is left.

## 1. How the numbers were made

Nobody can run the game client here, and the lead's real-server measurement holds the server lock, so the per-tick path was
measured in a new offline simulator of the datapack: `tools/dev/sim/ze/` (`zsim.py` on top of the fight suites' `psim.py`,
`zworld.py` = the scenarios, `zprofile.py` = this table, `zreport.py` = the Markdown). It runs the real functions from `rlk:load`
on: the player joins, the lobby is built, `rlk:run/start`, a door, a zone's fight, `rlk:mboss/test/start {id:"guardian"}`,
`rlk:boss/test/special {id:"scarlet"}`, with a scripted player (camera yaw, movement keys, a left click every 9 ticks).
It models entities with their NBT, passengers, attributes, effects, blocks (`fill` / `setblock` / `if block`), `schedule`,
macros and a simple mob walk. Run: `cd <copy of tools/dev/sim>/ze && python3 zprofile.py <roguelike> --json out.json`,
then `python3 zreport.py out.json` (about 3 minutes).

What is counted per tick (averages over the scenario unless marked):

- **commands**: every command line run, plus one for each `run` reached (the suites' convention).
- **unbounded @e**: `@e` selectors with no `distance=` / box and no `type=` that names one type: the game walks every loaded
  entity for each (a `limit=1` without `sort` stops at the first match, but a guard that finds nothing walks them all).
  **entities walked** = the sum of entities those selectors looked at. This grows with (mobs x their display parts) squared.
- **NBT reads**: `data get entity`, `if data entity`, `nbt=` selectors, `store ... run data get entity`, `function ... with entity`:
  each serialises the whole entity. **player NBT reads** are listed apart (the player is by far the largest: inventory,
  attributes, effects).
- **NBT writes**: `data modify / merge / remove entity`, `execute store ... entity`: serialise, and when the value changes (or
  always for `store`) load the whole entity again and send its synced data.
- **macro calls**: calls of a `$` function (each new argument set is parsed again; the game keeps only a few per function).
- **packet cmds**: particle, playsound, title / actionbar / tellraw / bossbar, `tp` / `rotate` of a non-marker that really
  moved, a changed NBT write on a non-marker, summon / kill of a non-marker, a player slot write, an attribute write. An
  attribute write of the same value and a `tp` to the same place send nothing in the game; the count is an upper bound there.
- **worst tick**: the single tick with the most commands, with the block positions `fill` touched and the summons in it.

Limits, plainly: these are counts, not milliseconds. The module shares of the two boss rows are underestimated (their rig
functions use things the simulator does not model and stop early; the engine share is not affected). Vanilla work outside
functions (mob pathfinding, entity tracking, lighting, chunk sends) is not in the table at all - see section 4.
A real-server micro-benchmark that turns the counts into microseconds (`tools/dev/sim/ze/bench/`, no player needed) is
written and queued behind the server lock; its table is added when it has run.

## 2. Profile of the unchanged tree (origin/wip/z 3a01dad1e)

| scenario | entities | commands | unbounded @e | entities walked | NBT reads | NBT writes | player NBT reads | macro calls | packet cmds | worst tick: commands · blocks · summons |
|---|---|---|---|---|---|---|---|---|---|---|
| lobby idle (루미네) | 164 | 1397 | 105 | 17130 | 13 | 0.0 | 3.0 | 1.4 | 3.8 | 2060 · 0 · 0 |
| lobby walk (루미네) | 164 | 1419 | 119 | 19358 | 19 | 2.0 | 3.0 | 2.3 | 7.8 | 1960 · 0 · 0 |
| lobby idle (아를레키노) | 175 | 1572 | 134 | 22893 | 16 | 11 | 3.0 | 3.4 | 15 | 2234 · 0 · 0 |
| lobby walk (아를레키노) | 175 | 1581 | 148 | 25185 | 22 | 13 | 3.0 | 4.4 | 27 | 2134 · 0 · 0 |
| room, no fight (standing) | 174 | 1101 | 117 | 20178 | 14 | 0.0 | 3.5 | 1.5 | 4.4 | 2954 · 0 · 0 |
| room, no fight (walking) | 174 | 1189 | 132 | 22424 | 20 | 2.0 | 3.5 | 2.2 | 10 | 2307 · 0 · 0 |
| door: the tick it opens (+4 after) | 174 | 1625 | 118 | 20246 | 16 | 0.0 | 3.4 | 1.6 | 5.4 | 2604 · 28088 · 0 |
| zone entry (first 19 ticks: seal, floor wave) | 194 | 1777 | 124 | 23316 | 18 | 1.3 | 3.5 | 7.2 | 8.6 | 3125 · 20500 · 24 |
| wave spawn (4 ticks around it) | 250 | 2488 | 232 | 55124 | 36 | 37 | 3.5 | 12 | 64 | 3167 · 0 · 48 |
| room fight, the wave as spawned (5 mobs) | 282 | 2469 | 242 | 63118 | 49 | 23 | 3.5 | 6.1 | 44 | 3923 · 0 · 2 |
| room fight 3 mobs | 251 | 2091 | 228 | 53396 | 37 | 15 | 3.5 | 4.7 | 28 | 3527 · 0 · 4 |
| room fight 8 mobs | 353 | 3287 | 279 | 87306 | 66 | 40 | 3.5 | 10.0 | 44 | 5395 · 27 · 22 |
| room fight 15 mobs | 485 | 4936 | 349 | 144742 | 107 | 72 | 3.5 | 18 | 93 | 7170 · 27 · 25 |
| kills until the room is clear (15 mobs at 1 HP) + 30 ticks | 399 | 3858 | 303 | 107657 | 82 | 50 | 3.5 | 13 | 68 | 6995 · 27 · 25 |
| mid-boss fight (파수꾼): before it (arena build, entry) | 232 | 1680 | 119 | 26138 | 16 | 1.8 | 3.6 | 2.2 | 8.2 | 3939 · 93976 · 31 |
| mid-boss fight (파수꾼) | 269 | 2125 | 148 | 36992 | 19 | 3.0 | 3.0 | 6.3 | 18 | 3089 · 0 · 28 |
| 홍련 fight: before it (arena build, entry) | 208 | 1905 | 124 | 25014 | 15 | 3.2 | 3.6 | 1.5 | 12 | 6507 · 49023 · 44 |
| 홍련 fight | 278 | 1446 | 147 | 38221 | 16 | 3.9 | 3.0 | 1.4 | 8.9 | 2232 · 0 · 1 |

Read it like this:

- **Lobby, standing or walking: about 1 400 - 1 600 commands a tick, 105 - 148 full entity walks (17 000 - 25 000 entity
  visits), 13 - 22 entity NBT reads of which 3 are the player.** Walking adds almost nothing on the server (+20 commands,
  +6 NBT reads: `view/move`). So the server tick is *not* heavier while walking than while standing; whatever makes the walk
  stutter and not the idle is not the datapack's per-tick command load (lane ZV's client interpolation, or vanilla entity
  work). The lobby is however never cheap: a quarter of the tick is two rays (`lobby/obj/aim_step` 249 commands every tick
  and `view/aim_step` 130 - 170), and `player/tick` is 600 - 780.
- **A room without a fight: 1 100 - 1 200 commands**, with a spike to 2 300 - 2 950 whenever the minimap redraws
  (`minimap/draw` 1 453 commands in one tick; it redraws on every change of cell / door / zone and at least every 20th pass).
- **The door**: the tick the player comes within 2.6 blocks, `room/tick.mcfunction:11` -> `room/door_reveal.mcfunction:4-5`
  -> `room/zone_build.mcfunction:6` (`room/zb_fn` -> `room/lz/<fn>_<theme>`) runs the whole zone build in that one tick:
  **148 `fill` commands over 28 088 block positions** for the profiled zone (the 2 160 generated `room/lz/*` files have
  41 - 317 `fill` lines each), then `room/zone_build.mcfunction:12-13` steps the doors, and the next tick the minimap redraws
  (1 453 commands). In commands this is small (171); the cost is the block changes: every changed section is re-lit and sent
  to the client again, and the client rebuilds those chunk sections - the stutter at the door is this tick. See 3.3.
- **Entering the zone**: `room/wave_tick` re-tiles the floor from the centre outward for about 10 ticks
  (`room/wave_cells`: up to 20 500 block positions in one tick), 24 seal displays are summoned, the minimap redraws.
- **The wave spawn**: all mobs of the wave are summoned in one tick (`room/mob_wave` -> `mob_loop` -> `mob_try`), their
  rigs the next: for the 5 mobs of the first room 88 entities appear within 4 ticks (17.6 entities a mob: 8 rig item displays, 6
  bar displays, the click shield, the brain, markers), the worst tick has 48 summons, 64 entity NBT writes, 122 packet-making
  commands and 85 000 entity visits. With 15 mobs (later maps) scale by three.
- **A fight costs per mob and per tick** (from the 3 -> 15 mob rows): **+237 commands, +10 full entity walks, +7 600
  entity visits (rising, the walks are quadratic), +5.8 NBT reads, +4.8 NBT writes, +1.1 macro calls with new arguments,
  +11 `tp` of display entities, +19.5 entities.** At 15 mobs: 4 936 commands, 349 walks = 145 000 entity visits, 107 NBT
  reads and 72 NBT writes every tick, worst tick 7 170.
- **Boss fights**: the engine around a boss is 1 150 - 1 600 commands a tick (it is the room-without-fight load plus the
  seal, bars and hit tests); the arena build before the 홍련 fight is the largest block job in the pack: 21 slices on 21
  consecutive ticks, the worst (`mboss/arena/hr_field/s/3`) **2 450 `fill` commands and 46 025 block positions in one tick**,
  12 700 block positions a tick on average while it runs. It runs before the fight (behind the rift's fade), not in it.

### 2.1 Where the fight tick goes (15 mobs, per tick)

| part | lane | commands | full entity walks | notes |
|---|---|---|---|---|
| `cm/world` -> `cm/tick` -> `cm/vis`, `cm/<type>/rig/tick` | mobs (not ZE) | 2 391 | 12 + about 75 in the rigs | 8 rig parts a mob are free entities moved by `tp` every tick: 11 `tp` a mob a tick |
| `mob/tick` (+ `mob/shield_ensure` 345, `mob/hb_num`) | ZE | 855 | 0 (3 near scans a mob) | 2 NBT reads + 2 NBT writes a mob a tick, 1 macro call a mob a tick with new arguments |
| `player/tick` | ZE (+ZI hooks) | 674 | 6 | 3 player NBT reads a tick (`player/tick:15`, `player/health_tick:6`, `player/hunger:3`) |
| `cm/clean` | mobs (not ZE) | 62 | 31 = 15 000 visits | orphan clean-up, every tick |
| `items/hook/tick_world` | ZI | 21 | 21 = 10 200 visits | 21 guards that find nothing |
| `tick` itself | ZE | 95 | 25 = 9 100 visits | guards `if entity @e[tag=...,limit=1]` that find nothing walk every entity |
| `mob/hb_cleanup` | ZE | 110 | 18 = 8 700 visits | every tick while a mob exists |
| `room/tick` (`seal_all`, `seal_tick`) | rooms (not ZE) | 177 | 6 | every tick of a fight |
| `combat/mshield_tick` | ZE | 53 | 4 | 2 NBT reads per click shield per tick (32) |
| `player/def/input` | ZE | 22 | 1 | 1 NBT read per interaction entity per tick (18) |
| `view/tick` | ZV | 166 | 7 - 17 | |
| `minimap/tick` | ZE | 95 avg, 1 561 on a redraw | 2 | |

One-tick spikes seen in fights: a cannon mob's shot (`cm/cn/tick` -> `fuse` -> `fire` -> `shot` -> `arc` -> `cm/cn/sim`:
2 300 commands and 370 changed NBT writes in the one tick it fires), the minimap redraw (1 453), the 10-second inventory
fallback in `player/tick` (`items/equip_scan` 518 + `engravings/scan` 345 + `engravings/info_build` 294).

### 2.2 What makes packets (5-mob fight, per tick)

| producer | lane | per tick | what |
|---|---|---|---|
| `cm/sw/rig/tick`, `cm/fm/rig/tick`, `cm/ar/rig/tick` ... | mobs (not ZE) | 44 `tp` (8 - 16 a mob) + 14 changed NBT writes | every rig part is its own entity teleported each tick: one position packet per part per tick while the mob moves or turns |
| `mob/shield_ensure` | ZE | 5 `tp` (1 a mob) | the click shield is teleported onto its mob every tick |
| `mob/tick` | ZE | 5 NBT writes (1 a mob) | health bar scale written every tick (no packet when unchanged, but a full NBT load) |
| `cm/fm/slot`, `cm/fm/charge`, `cm/pj/fb` | mobs (not ZE) | 3.8 particle commands | fire mage orbs and fire balls |
| `view/move`, `view/tick`, `combat/atkblock_follow` | ZV / ZE | 3 - 4 `tp` | avatar, seat, input shield |
| `minimap/tick`, `player/hud/tick` | ZE | 1 bossbar name + 1 actionbar | every 2nd tick / every tick |
| `player/apply_attributes_macro` | ZE | 2 attribute writes | same value almost always: no packet in the game |

62 `tp` of display entities a tick x 20 = about 1 250 position packets a second with 5 mobs: this is the size of the jump
the user's video shows (124 -> 1 104 packets a second received in the first fight). The mob rigs make four fifths of it.

### 2.3 Per scenario detail (top functions, scans, NBT, packets, worst tick)

#### lobby idle (루미네)
per tick avg (max): cmds 1397.1 (2060), scans 104.9 (116), visits 17130.1 (18892), near 80.0 (80), nbt_r 13.0 (13), pnbt_r 3.0 (3), macro 1.4 (44), text 1.7 (3), tp 4.0 (4), attr 2.0 (3), items 0.1 (11), if_items 50.6 (93), pkt 3.8 (15)
top functions, inclusive commands a tick (self): `player/tick` 605 (68); `lobby/tick` 304 (12); `view/tick` 302 (33); `lobby/ptick` 292 (19); `lobby/obj/aim` 251 (2); `lobby/obj/aim_step` 249 (249); `items/hook/tick_player` 183 (170); `view/aim` 176 (5); `view/aim_step` 171 (171); `items/stat_light` 61 (26); `player/hotbar/tick` 56 (6); `player/update_item` 52 (52)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `shop/tick` 3.0; `lobby/tick` 3.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0; `combat/atkblock_manage` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `player/hud/tick` 1.0; `minimap/tick` 0.5; `view/xhair` 0.2; `player/inv/place_lock_do` 0.1; `view/slow` 0.0; `engravings/info_build` 0.0; `engravings/info_place` 0.0
worst tick (#121): {'cmds': 2060, 'scans': 105, 'visits': 17148, 'near': 80, 'nbt_r': 13, 'pnbt_r': 3, 'macro': 44, 'text': 2, 'tp': 4, 'attr': 2, 'items': 11, 'if_items': 93, 'pkt': 15}; top: `player/tick` 1263; `items/equip_scan` 518; `engravings/scan` 345; `lobby/tick` 304; `view/tick` 301; `engravings/info_build` 294; `lobby/ptick` 292; `lobby/obj/aim` 251

#### lobby walk (루미네) — W + sprint, the camera turns 3 deg a tick for 30 of every 70 ticks
per tick avg (max): cmds 1419.5 (1960), scans 118.9 (130), visits 19358.1 (21120), near 73.4 (116), nbt_r 19.0 (19), nbt_w 2.0 (2), nbt_wc 2.0 (2), pnbt_r 3.0 (3), macro 2.3 (45), macro_new 0.4 (1), text 1.7 (3), tp 7.0 (7), attr 2.0 (4), items 0.1 (11), if_items 50.5 (93), pkt 7.8 (21)
top functions, inclusive commands a tick (self): `player/tick` 603 (68); `view/tick` 338 (33); `lobby/tick` 292 (12); `lobby/ptick` 280 (15); `lobby/obj/aim` 251 (2); `lobby/obj/aim_step` 249 (249); `items/hook/tick_player` 183 (170); `view/aim` 136 (5); `view/aim_step` 130 (130); `view/move` 115 (85); `items/stat_light` 61 (26); `player/hotbar/tick` 56 (6)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `view/move` 10.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `view/turn` 4.0
entity NBT reads + writes a tick by function: `view/move` 6.0; `player/def/input` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/turn` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `view/move` 1.4; `player/hud/tick` 1.0; `combat/atkblock_manage` 0.7; `combat/atkblock_follow` 0.7; `view/tick` 0.7; `minimap/tick` 0.5; `view/turn_go` 0.4; `view/xhair` 0.2; `player/inv/place_lock_do` 0.1
worst tick (#121): {'cmds': 1960, 'scans': 119, 'visits': 19376, 'near': 53, 'nbt_r': 19, 'nbt_w': 2, 'nbt_wc': 2, 'pnbt_r': 3, 'macro': 45, 'macro_new': 1, 'text': 2, 'tp': 7, 'attr': 2, 'items': 11, 'if_items': 93, 'pkt': 21}; top: `player/tick` 1263; `items/equip_scan` 518; `engravings/scan` 345; `engravings/info_build` 294; `lobby/tick` 289; `lobby/ptick` 277; `lobby/obj/aim` 251; `lobby/obj/aim_step` 249

#### lobby idle (아를레키노)
per tick avg (max): cmds 1571.5 (2234), scans 133.7 (135), visits 22892.8 (23129), near 80.0 (80), nbt_r 16.0 (16), nbt_w 11.0 (11), nbt_wc 11.0 (11), pnbt_r 3.0 (3), macro 3.4 (46), text 1.7 (3), tp 15.0 (15), attr 2.0 (3), items 0.1 (11), if_items 49.4 (91), pkt 14.8 (26)
top functions, inclusive commands a tick (self): `player/tick` 779 (68); `lobby/tick` 304 (12); `view/tick` 302 (33); `lobby/ptick` 292 (19); `lobby/obj/aim` 251 (2); `lobby/obj/aim_step` 249 (249); `items/hook/tick_player` 183 (170); `view/aim` 176 (5); `view/aim_step` 171 (171); `char/motion/tick` 168 (18); `char/motion/loco/tick` 103 (19); `items/stat_light` 62 (27)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `char/motion/tick` 5.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `char/arlecchino/mk_clean` 4.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `char/motion/loco/observe` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `player/hud/tick` 1.0; `minimap/tick` 0.5; `char/motion/loco/arle/idle_s/0` 0.3; `char/motion/loco/arle/idle_s/1` 0.3; `char/motion/loco/arle/idle_s/2` 0.3; `char/motion/loco/arle/idle_s/3` 0.3; `char/motion/loco/arle/idle_s/4` 0.3; `char/motion/loco/arle/idle_s/5` 0.3; `char/motion/loco/arle/idle_s/6` 0.3
worst tick (#91): {'cmds': 2234, 'scans': 134, 'visits': 22954, 'near': 80, 'nbt_r': 16, 'nbt_w': 11, 'nbt_wc': 11, 'pnbt_r': 3, 'macro': 46, 'text': 2, 'tp': 15, 'attr': 2, 'items': 11, 'if_items': 91, 'pkt': 26}; top: `player/tick` 1437; `items/equip_scan` 518; `engravings/scan` 345; `lobby/tick` 304; `view/tick` 301; `engravings/info_build` 294; `lobby/ptick` 292; `lobby/obj/aim` 251

#### lobby walk (아를레키노) — W + sprint, the camera turns 3 deg a tick for 30 of every 70 ticks
per tick avg (max): cmds 1580.9 (2134), scans 148.0 (160), visits 25185.2 (27238), near 73.4 (116), nbt_r 22.0 (22), nbt_w 13.3 (24), nbt_wc 13.3 (24), pnbt_r 3.0 (3), macro 4.4 (47), macro_new 0.5 (3), text 1.7 (3), tp 18.0 (18), attr 2.0 (3), items 0.1 (11), if_items 49.3 (91), pkt 26.5 (44)
top functions, inclusive commands a tick (self): `player/tick` 764 (68); `view/tick` 338 (33); `lobby/tick` 292 (12); `lobby/ptick` 280 (15); `lobby/obj/aim` 251 (2); `lobby/obj/aim_step` 249 (249); `items/hook/tick_player` 183 (170); `char/motion/tick` 156 (18); `view/aim` 136 (5); `view/aim_step` 130 (130); `view/move` 115 (85); `char/motion/loco/tick` 86 (18)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `view/move` 10.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `char/motion/tick` 5.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0
entity NBT reads + writes a tick by function: `view/move` 6.0; `player/def/input` 3.0; `char/motion/loco/observe` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/turn` 2.0; `view/av_tick` 1.0; `player/tick` 1.0
packet-making commands a tick by function: `char/motion/loco/tick` 7.4; `player/apply_attributes_macro` 2.0; `view/move` 1.4; `player/hud/tick` 1.0; `combat/atkblock_manage` 0.7; `combat/atkblock_follow` 0.7; `view/tick` 0.7; `char/motion/loco/arle/run_s/0` 0.7; `char/motion/loco/arle/run_s/1` 0.6; `char/motion/loco/arle/run_s/2` 0.6
worst tick (#91): {'cmds': 2134, 'scans': 148, 'visits': 25193, 'near': 53, 'nbt_r': 22, 'nbt_w': 13, 'nbt_wc': 13, 'pnbt_r': 3, 'macro': 47, 'text': 2, 'tp': 18, 'attr': 2, 'items': 11, 'if_items': 91, 'pkt': 27}; top: `player/tick` 1437; `items/equip_scan` 518; `engravings/scan` 345; `engravings/info_build` 294; `lobby/tick` 289; `lobby/ptick` 277; `lobby/obj/aim` 251; `lobby/obj/aim_step` 249

#### room, no fight (standing)
per tick avg (max): cmds 1101.0 (2954), scans 117.5 (126), visits 20178.3 (21526), near 15.0 (15), nbt_r 14.1 (17), pnbt_r 3.5 (4), macro 1.5 (45), text 2.2 (4), tp 5.0 (5), attr 2.0 (3), items 0.1 (11), if_items 52.6 (103), pkt 4.4 (17)
top functions, inclusive commands a tick (self): `player/tick` 605 (68); `view/tick` 200 (33); `items/hook/tick_player` 183 (170); `minimap/tick` 84 (15); `view/aim` 74 (5); `view/aim_step` 69 (69); `items/stat_light` 61 (26); `player/hotbar/tick` 56 (6); `player/update_item` 52 (52); `player/hotbar/place` 50 (7); `char/hotbar` 39 (39); `view/move` 38 (38)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `room/tick` 8.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `shop/tick` 3.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0; `combat/atkblock_manage` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `minimap/tick` 1.0; `player/hud/tick` 1.0; `view/xhair` 0.2; `player/inv/place_lock_do` 0.1; `view/slow` 0.0; `minimap/arrow` 0.0; `engravings/info_build` 0.0; `engravings/info_place` 0.0; `view/ride_tick` 0.0
worst tick (#161): {'cmds': 2954, 'scans': 122, 'visits': 20958, 'near': 15, 'nbt_r': 17, 'pnbt_r': 4, 'macro': 45, 'text': 4, 'tp': 5, 'attr': 2, 'items': 11, 'if_items': 95, 'pkt': 17}; top: `minimap/tick` 1282; `player/tick` 1261; `minimap/draw` 1174; `items/equip_scan` 518; `engravings/scan` 345; `engravings/info_build` 294; `engravings/info_bucket_loop` 242; `player/inv/manage` 203

#### room, no fight (walking) — W + sprint in a 2.7-block circle inside the first zone
per tick avg (max): cmds 1189.0 (2307), scans 131.5 (140), visits 22424.4 (23764), near 13.5 (22), nbt_r 20.1 (23), nbt_w 2.0 (2), nbt_wc 2.0 (2), pnbt_r 3.5 (4), macro 2.2 (3), macro_new 0.5 (2), text 2.4 (4), tp 8.0 (8), attr 2.0 (4), if_items 52.2 (60), pkt 10.5 (12)
top functions, inclusive commands a tick (self): `player/tick` 598 (68); `view/tick` 268 (33); `items/hook/tick_player` 183 (170); `view/move` 115 (85); `minimap/tick` 111 (15); `view/aim` 65 (5); `items/stat_light` 60 (26); `view/aim_step` 60 (60); `player/hotbar/tick` 56 (6); `player/update_item` 52 (52); `player/hotbar/place` 50 (7); `char/hotbar` 39 (39)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `view/move` 10.0; `element/tick_world` 9.0; `room/tick` 8.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0
entity NBT reads + writes a tick by function: `view/move` 6.0; `player/def/input` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/turn` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0
packet-making commands a tick by function: `view/move` 2.0; `player/apply_attributes_macro` 2.0; `minimap/tick` 1.0; `combat/atkblock_manage` 1.0; `combat/atkblock_follow` 1.0; `player/hud/tick` 1.0; `view/turn_go` 1.0; `view/tick` 1.0; `minimap/arrow` 0.2; `view/xhair` 0.2
worst tick (#1): {'cmds': 2307, 'scans': 136, 'visits': 23196, 'near': 15, 'nbt_r': 23, 'nbt_w': 2, 'nbt_wc': 2, 'pnbt_r': 4, 'macro': 3, 'macro_new': 1, 'text': 4, 'tp': 8, 'attr': 2, 'if_items': 52, 'pkt': 12}; top: `minimap/tick` 1282; `minimap/draw` 1174; `player/tick` 537; `view/tick` 276; `items/hook/tick_player` 183; `view/move` 115; `minimap/arrow` 109; `minimap/zone_color` 95

#### door: the tick it opens (+4 after) — tick 0 = room/door_reveal builds the zone behind the door
per tick avg (max): cmds 1625.0 (2604), scans 117.8 (122), visits 20246.4 (20958), near 30.2 (31), nbt_r 15.6 (19), pnbt_r 3.4 (4), macro 1.6 (3), macro_new 0.4 (2), blocks 5617.6 (28088), fills 29.6 (148), sound 0.4 (2), text 2.4 (4), tp 5.0 (5), attr 2.0 (2), if_items 52.0 (52), pkt 5.4 (8)
top functions, inclusive commands a tick (self): `player/tick` 610 (68); `minimap/tick` 336 (13); `view/tick` 296 (33); `minimap/draw` 291 (146); `room/tick` 194 (17); `items/hook/tick_player` 183 (170); `room/door_reveal` 171 (2); `view/aim` 170 (5); `room/zone_build` 168 (3); `view/aim_step` 165 (165); `room/zb_fn` 160 (0); `room/lz/first2_2_3` 160 (46)
unbounded @e scans a tick by function: `tick` 27.2; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `room/tick` 8.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `shop/tick` 3.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0; `combat/atkblock_manage` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `player/hud/tick` 1.0; `minimap/tick` 0.8; `view/xhair` 0.4; `view/tick` 0.2; `combat/atkblock_manage` 0.2; `combat/atkblock_follow` 0.2; `minimap/arrow` 0.2; `snd/f8` 0.2; `snd/f9` 0.2
worst tick (#1): {'cmds': 2604, 'scans': 122, 'visits': 20958, 'near': 30, 'nbt_r': 19, 'pnbt_r': 4, 'macro': 2, 'text': 4, 'tp': 5, 'attr': 2, 'if_items': 52, 'pkt': 6}; top: `minimap/tick` 1560; `minimap/draw` 1453; `player/tick` 537; `view/tick` 295; `items/hook/tick_player` 183; `view/aim` 170; `view/aim_step` 165; `minimap/door_slot` 134

#### zone entry (first 19 ticks: seal, floor wave)
per tick avg (max): cmds 1776.8 (3125), scans 124.2 (226), visits 23315.8 (41899), near 53.0 (53), nbt_r 17.6 (26), nbt_w 1.3 (5), nbt_wc 1.3 (5), pnbt_r 3.5 (4), macro 7.2 (47), macro_new 1.2 (5), summon 1.3 (24), kill 0.2 (3), blocks 5904.4 (20500), fills 1.9 (13), particle 0.2 (1), sound 0.1 (1), text 2.4 (4), tp 6.3 (29), attr 2.1 (3), items 1.2 (11), if_items 56.9 (103), pkt 8.6 (31)
top functions, inclusive commands a tick (self): `player/tick` 665 (68); `view/tick` 434 (33); `view/aim` 308 (5); `view/aim_step` 303 (303); `room/tick` 278 (19); `minimap/tick` 211 (15); `items/hook/tick_player` 183 (170); `room/seal_all` 178 (28); `minimap/draw` 153 (77); `room/seal_tick` 151 (112); `items/stat_light` 64 (27); `room/wave_tick` 57 (13)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `room/tick` 6.2; `room/seal_spawn` 5.4; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `room/wave_tick` 2.6; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `room/seal_grow` 1.3; `minimap/signature` 1.1; `view/av_tick` 1.0; `player/tick` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `room/seal_spawn` 1.3; `room/seal_grow` 1.3; `minimap/tick` 1.1; `player/hud/tick` 1.0; `player/inv/place_lock_do` 0.9; `room/seal_all` 0.2; `engravings/info_build` 0.1; `engravings/info_place` 0.1; `view/xhair` 0.1
worst tick (#2): {'cmds': 3125, 'scans': 122, 'visits': 23071, 'near': 53, 'nbt_r': 24, 'nbt_w': 4, 'nbt_wc': 4, 'pnbt_r': 4, 'macro': 3, 'macro_new': 1, 'blocks': 2873, 'fills': 1, 'sound': 1, 'text': 4, 'tp': 5, 'attr': 2, 'if_items': 52, 'pkt': 11}; top: `minimap/tick` 1560; `minimap/draw` 1453; `player/tick` 537; `view/tick` 433; `room/tick` 406; `view/aim` 308; `view/aim_step` 303; `room/seal_all` 270

#### wave spawn (4 ticks around it) — room/mob_wave: every mob of the wave is summoned in one tick
per tick avg (max): cmds 2488.0 (3167), scans 231.8 (333), visits 55124.2 (85235), near 65.5 (71), nbt_r 35.5 (45), nbt_w 36.8 (64), nbt_wc 25.8 (48), pnbt_r 3.5 (4), macro 12.5 (27), macro_new 5.0 (15), summon 21.5 (48), particle 1.2 (5), sound 0.2 (1), text 2.5 (3), tp 30.0 (55), attr 10.0 (22), if_items 52.0 (52), pkt 63.8 (122)
top functions, inclusive commands a tick (self): `player/tick` 598 (68); `room/tick` 495 (19); `view/tick` 434 (33); `cm/world` 411 (10); `cm/tick` 400 (88); `room/combat_tick` 321 (2); `room/combat_wait` 319 (2); `room/mob_wave` 317 (2); `room/mob_loop` 314 (7); `view/aim` 308 (5); `room/mob_try` 308 (11); `view/aim_step` 303 (303)
unbounded @e scans a tick by function: `tick` 26.0; `items/hook/tick_world` 21.0; `cm/clean` 15.5; `element/tick_world` 9.0; `mob/hb_cleanup` 9.0; `mob/hb_spawn` 8.8; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `cm/fm/rig/pose/0` 7.0; `cm/sw/rig/pose/0` 7.0
entity NBT reads + writes a tick by function: `combat/mshield_tick` 7.0; `cm/fm/rig/pose/0` 7.0; `cm/sw/rig/pose/0` 7.0; `cm/ar/rig/pose/0` 5.0; `mob/tick` 5.0; `player/def/input` 4.2; `cm/sw/rig/pose/10` 3.5; `room/mob_try` 2.5; `mob/hb_num` 2.5; `cm/ar/rig/pose/10` 2.5
packet-making commands a tick by function: `mob/hb_spawn` 6.2; `room/mob_init2` 3.8; `cm/fm/rig/create` 3.5; `cm/fm/rig/pose/0` 3.5; `cm/sw/rig/create` 3.5; `cm/sw/rig/pose/0` 3.5; `cm/sw/rig/tick` 3.5; `cm/sw/rig/pose/10` 3.5; `mob/vhp_pin` 2.5; `cm/ar/rig/create` 2.5
worst tick (#2): {'cmds': 3167, 'scans': 333, 'visits': 85235, 'near': 71, 'nbt_r': 43, 'nbt_w': 64, 'nbt_wc': 26, 'pnbt_r': 3, 'macro': 16, 'macro_new': 5, 'summon': 38, 'text': 1, 'tp': 55, 'attr': 14, 'if_items': 52, 'pkt': 72}; top: `cm/world` 865; `cm/tick` 841; `player/tick` 659; `cm/vis` 593; `view/tick` 433; `mob/setup` 420; `mob/tick` 320; `view/aim` 308

#### room fight, the wave as spawned (5 mobs)
per tick avg (max): cmds 2469.4 (3923), scans 242.4 (284), visits 63117.6 (72255), near 24.3 (31), nbt_r 48.6 (53), nbt_w 22.6 (52), nbt_wc 16.5 (46), pnbt_r 3.5 (4), macro 6.1 (7), macro_new 0.1 (1), summon 0.2 (2), kill 0.1 (1), particle 2.9 (16), sound 0.3 (3), text 2.3 (4), tp 58.6 (64), attr 2.0 (3), if_items 52.6 (60), pkt 44.0 (90)
top functions, inclusive commands a tick (self): `cm/world` 795 (19); `cm/tick` 776 (174); `player/tick` 598 (67); `cm/vis` 498 (65); `mob/tick` 285 (165); `view/tick` 200 (33); `items/hook/tick_player` 183 (170); `room/tick` 177 (19); `cm/fm/rig/tick` 175 (124); `cm/sw/rig/tick` 162 (106); `room/seal_all` 150 (29); `room/seal_tick` 121 (120)
unbounded @e scans a tick by function: `cm/clean` 31.0; `tick` 25.1; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `cm/world` 12.0; `view/move` 10.0; `cm/fm/rig/tick` 10.0; `cm/sw/rig/tick` 10.0; `element/tick_world` 9.0; `view/tick` 7.0
entity NBT reads + writes a tick by function: `combat/mshield_tick` 12.0; `mob/tick` 10.0; `player/def/input` 8.0; `view/move` 6.0; `mob/hb_num` 5.0; `cm/fm/rig/tick` 4.0; `cm/sw/rig/tick` 4.0; `tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0
packet-making commands a tick by function: `cm/sw/rig/tick` 14.0; `cm/ar/rig/tick` 2.8; `mob/shield_ensure` 2.3; `cm/fm/slot` 2.1; `view/move` 2.0; `player/apply_attributes_macro` 2.0; `minimap/tick` 1.0; `combat/atkblock_manage` 1.0; `combat/atkblock_follow` 1.0; `player/hud/tick` 1.0
worst tick (#59): {'cmds': 3923, 'scans': 238, 'visits': 62921, 'near': 23, 'nbt_r': 53, 'nbt_w': 16, 'nbt_wc': 10, 'pnbt_r': 4, 'macro': 7, 'particle': 6, 'text': 4, 'tp': 62, 'attr': 2, 'if_items': 52, 'pkt': 41}; top: `minimap/tick` 1561; `minimap/draw` 1453; `cm/world` 872; `cm/tick` 853; `player/tick` 538; `cm/vis` 488; `mob/tick` 285; `room/tick` 190

#### room fight 3 mobs — mobs with 1 000 000 HP so the count stays; a click every 9 ticks
per tick avg (max): cmds 2091.4 (3527), scans 227.9 (273), visits 53396.3 (63384), near 17.3 (28), nbt_r 36.6 (45), nbt_w 15.2 (35), nbt_wc 11.1 (31), pnbt_r 3.5 (4), macro 4.7 (47), macro_new 0.2 (4), summon 0.3 (4), kill 0.4 (17), particle 2.4 (16), sound 0.3 (4), text 2.2 (4), tp 43.1 (56), attr 2.0 (3), items 0.2 (11), if_items 53.0 (103), pkt 28.1 (63)
top functions, inclusive commands a tick (self): `player/tick` 669 (67); `cm/world` 476 (17); `cm/tick` 459 (101); `cm/vis` 300 (39); `view/tick` 192 (33); `items/hook/tick_player` 183 (170); `room/tick` 177 (19); `mob/tick` 171 (99); `room/seal_all` 150 (29); `room/seal_tick` 121 (120); `cm/ar/rig/tick` 94 (70); `minimap/tick` 92 (15)
unbounded @e scans a tick by function: `cm/clean` 31.0; `tick` 25.1; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `cm/world` 12.0; `view/move` 10.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `room/tick` 6.0
entity NBT reads + writes a tick by function: `combat/mshield_tick` 8.0; `player/def/input` 6.0; `view/move` 6.0; `mob/tick` 6.0; `mob/hb_num` 3.0; `cm/fm/rig/tick` 2.1; `tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `cm/sw/rig/tick` 2.0
packet-making commands a tick by function: `cm/sw/rig/tick` 4.9; `player/apply_attributes_macro` 2.0; `view/move` 1.9; `cm/fm/slot` 1.5; `minimap/tick` 1.0; `player/hud/tick` 1.0; `combat/text_tick` 0.9; `view/face_aim` 0.9; `view/tick` 0.9; `combat/atkblock_manage` 0.9
worst tick (#146): {'cmds': 3527, 'scans': 229, 'visits': 54195, 'near': 18, 'nbt_r': 41, 'nbt_w': 12, 'nbt_wc': 8, 'pnbt_r': 4, 'macro': 5, 'particle': 4, 'text': 4, 'tp': 44, 'attr': 2, 'if_items': 52, 'pkt': 23}; top: `minimap/tick` 1561; `minimap/draw` 1453; `player/tick` 600; `cm/world` 517; `cm/tick` 500; `cm/vis` 279; `room/tick` 190; `view/tick` 185

#### room fight 8 mobs — mobs with 1 000 000 HP so the count stays; a click every 9 ticks
per tick avg (max): cmds 3286.9 (5395), scans 278.8 (318), visits 87306.0 (101001), near 36.6 (41), nbt_r 65.5 (70), nbt_w 39.9 (316), nbt_wc 28.5 (305), pnbt_r 3.5 (4), macro 10.0 (52), macro_new 0.1 (6), summon 0.6 (22), kill 0.6 (24), blocks 0.2 (27), fills 0.0 (1), particle 3.8 (17), sound 0.5 (4), text 2.2 (4), tp 99.1 (128), attr 4.1 (5), items 0.2 (11), if_items 53.0 (103), pkt 43.7 (90)
top functions, inclusive commands a tick (self): `cm/world` 1291 (22); `cm/tick` 1269 (272); `cm/vis` 811 (113); `player/tick` 667 (67); `mob/tick` 456 (264); `cm/ar/rig/tick` 294 (210); `view/tick` 188 (33); `mob/shield_ensure` 184 (184); `items/hook/tick_player` 183 (170); `room/tick` 177 (19); `room/seal_all` 150 (29); `room/seal_tick` 121 (120)
unbounded @e scans a tick by function: `cm/clean` 31.0; `tick` 25.1; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `cm/ar/rig/tick` 15.0; `cm/world` 12.0; `view/move` 10.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0
entity NBT reads + writes a tick by function: `combat/mshield_tick` 18.0; `mob/tick` 16.0; `player/def/input` 11.0; `mob/hb_num` 8.0; `view/move` 6.0; `cm/ar/rig/tick` 6.0; `cm/sh/rig/tick` 3.0; `tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0
packet-making commands a tick by function: `cm/ar/rig/tick` 7.8; `cm/sh/rig/tick` 5.8; `player/apply_attributes_macro` 2.0; `cm/cn/stabilize` 2.0; `mob/shield_ensure` 1.6; `cm/pj/cb_step` 1.3; `view/move` 1.0; `minimap/tick` 1.0; `player/hud/tick` 1.0; `combat/text_tick` 0.8
worst tick (#58): {'cmds': 5395, 'scans': 308, 'visits': 101001, 'near': 39, 'nbt_r': 70, 'nbt_w': 316, 'nbt_wc': 305, 'pnbt_r': 3, 'macro': 11, 'macro_new': 2, 'summon': 22, 'kill': 1, 'particle': 8, 'sound': 1, 'text': 1, 'tp': 101, 'attr': 5, 'if_items': 52, 'pkt': 74}; top: `cm/world` 3253; `cm/tick` 3231; `cm/cn/tick` 2001; `cm/cn/fuse` 1992; `cm/cn/fire` 1980; `cm/cn/shot` 1947; `cm/cn/arc` 1938; `cm/cn/sim` 1854

#### room fight 15 mobs — mobs with 1 000 000 HP so the count stays; a click every 9 ticks
per tick avg (max): cmds 4936.1 (7170), scans 349.4 (408), visits 144741.7 (170957), near 66.6 (97), nbt_r 106.7 (122), nbt_w 72.0 (388), nbt_wc 53.3 (370), pnbt_r 3.5 (4), macro 17.8 (59), macro_new 0.3 (3), summon 1.2 (25), kill 1.2 (24), blocks 0.5 (27), fills 0.0 (2), particle 7.5 (28), sound 1.1 (10), text 2.3 (4), tp 176.8 (208), attr 4.2 (6), items 0.3 (11), if_items 53.0 (103), pkt 93.1 (158)
top functions, inclusive commands a tick (self): `cm/world` 2391 (29); `cm/tick` 2362 (509); `cm/vis` 1527 (208); `mob/tick` 855 (495); `player/tick` 674 (67); `cm/ar/rig/tick` 481 (350); `mob/shield_ensure` 345 (345); `cm/sw/rig/tick` 224 (157); `cm/sh/rig/tick` 190 (136); `cm/fm/rig/tick` 188 (127); `items/hook/tick_player` 183 (170); `room/tick` 177 (19)
unbounded @e scans a tick by function: `cm/clean` 31.0; `tick` 25.1; `cm/ar/rig/tick` 24.9; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `cm/sw/rig/tick` 15.0; `cm/sh/rig/tick` 12.0; `cm/world` 12.0; `cm/ar/rig/select` 10.0; `cm/fm/rig/tick` 10.0
entity NBT reads + writes a tick by function: `combat/mshield_tick` 32.0; `mob/tick` 30.0; `player/def/input` 18.0; `mob/hb_num` 15.0; `cm/ar/rig/tick` 10.0; `cm/sw/rig/tick` 6.2; `cm/sh/rig/tick` 6.1; `cm/fm/rig/tick` 4.0; `cm/im/rig/tick` 4.0; `view/move` 3.1
packet-making commands a tick by function: `cm/sw/rig/tick` 14.2; `cm/sh/rig/tick` 10.2; `cm/ar/rig/tick` 5.8; `mob/shield_ensure` 4.6; `cm/fm/rig/tick` 3.7; `combat/text_tick` 3.0; `cm/pj/cb_step` 2.8; `player/apply_attributes_macro` 2.0; `cm/cn/stabilize` 2.0; `cm/fm/slot` 1.7
worst tick (#129): {'cmds': 7170, 'scans': 377, 'visits': 151878, 'near': 62, 'nbt_r': 108, 'nbt_w': 388, 'nbt_wc': 370, 'pnbt_r': 3, 'macro': 18, 'summon': 22, 'kill': 2, 'particle': 7, 'sound': 1, 'text': 1, 'tp': 172, 'attr': 4, 'if_items': 52, 'pkt': 121}; top: `cm/world` 4751; `cm/tick` 4722; `cm/cn/tick` 2316; `cm/cn/fuse` 2307; `cm/cn/fire` 2295; `cm/cn/shot` 2262; `cm/cn/arc` 2253; `cm/cn/sim` 2169

#### kills until the room is clear (15 mobs at 1 HP) + 30 ticks — gold, heal orbs, xp, the clear tick
per tick avg (max): cmds 3858.0 (6995), scans 303.0 (420), visits 107656.9 (163000), near 50.9 (94), nbt_r 81.6 (119), nbt_w 50.2 (435), nbt_wc 36.6 (422), pnbt_r 3.5 (4), macro 12.6 (59), macro_new 0.3 (6), summon 0.8 (25), kill 1.3 (27), blocks 0.2 (27), fills 0.0 (2), particle 6.4 (24), sound 0.8 (10), text 2.3 (4), tp 122.3 (194), attr 4.1 (7), items 0.3 (11), if_items 53.8 (107), pkt 67.8 (166)
top functions, inclusive commands a tick (self): `cm/world` 1612 (24); `cm/tick` 1588 (346); `cm/vis` 1025 (142); `player/tick` 658 (67); `mob/tick` 584 (338); `cm/ar/rig/tick` 299 (217); `mob/shield_ensure` 236 (236); `view/tick` 205 (33); `items/hook/tick_player` 183 (170); `room/tick` 177 (19); `cm/fm/rig/tick` 173 (118); `cm/im/rig/tick` 155 (105)
unbounded @e scans a tick by function: `cm/clean` 31.0; `tick` 25.1; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `cm/ar/rig/tick` 15.6; `cm/world` 12.0; `cm/sw/rig/tick` 10.5; `cm/fm/rig/tick` 9.3; `element/tick_world` 9.0; `cm/im/rig/tick` 8.7
entity NBT reads + writes a tick by function: `combat/mshield_tick` 22.5; `mob/tick` 20.5; `player/def/input` 13.3; `mob/hb_num` 10.2; `cm/ar/rig/tick` 6.2; `view/move` 4.4; `cm/sw/rig/tick` 4.2; `cm/fm/rig/tick` 3.7; `cm/im/rig/tick` 3.5; `cleanup_grounditems` 3.2
packet-making commands a tick by function: `cm/sw/rig/tick` 6.1; `cm/ar/rig/tick` 4.1; `cm/im/rig/tick` 4.0; `cm/fm/rig/tick` 2.7; `cm/fm/slot` 2.5; `mob/shield_ensure` 2.5; `combat/text_tick` 2.0; `player/apply_attributes_macro` 2.0; `cm/cn/stabilize` 2.0; `cm/pj/cb_step` 1.9
worst tick (#213): {'cmds': 6995, 'scans': 335, 'visits': 118092, 'near': 43, 'nbt_r': 85, 'nbt_w': 435, 'nbt_wc': 422, 'pnbt_r': 3, 'macro': 13, 'summon': 23, 'kill': 2, 'particle': 18, 'sound': 3, 'text': 1, 'tp': 118, 'attr': 4, 'if_items': 56, 'pkt': 125}; top: `cm/world` 4569; `cm/tick` 4545; `cm/cn/tick` 2801; `cm/cn/fuse` 2792; `cm/cn/fire` 2780; `cm/cn/shot` 2747; `cm/cn/arc` 2738; `cm/cn/sim` 2654

#### mid-boss fight (파수꾼): before it (arena build, entry) — 30 ticks from the test command to the first fight tick
per tick avg (max): cmds 1679.6 (3939), scans 118.7 (149), visits 26138.0 (33697), near 28.0 (28), nbt_r 15.6 (26), nbt_w 1.8 (10), nbt_wc 1.8 (10), pnbt_r 3.6 (7), macro 2.2 (8), macro_new 1.2 (7), summon 1.1 (31), blocks 6046.3 (93976), fills 23.6 (677), particle 0.3 (2), sound 0.1 (2), text 2.2 (9), tp 5.1 (9), attr 2.5 (15), if_items 52.3 (60), pkt 8.2 (64)
top functions, inclusive commands a tick (self): `player/tick` 598 (68); `room/tick` 483 (19); `room/seal_all` 341 (54); `room/seal_tick` 287 (239); `view/tick` 285 (34); `items/hook/tick_player` 183 (170); `view/aim` 158 (5); `view/aim_step` 153 (153); `minimap/tick` 125 (15); `room/combat_tick` 84 (3); `room/combat_wait` 81 (3); `room/mob_wave` 78 (0)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `room/tick` 6.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `room/fall/tick` 3.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `room/seal_grow` 1.6; `room/wave_tick` 1.2; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0
packet-making commands a tick by function: `player/apply_attributes_macro` 2.0; `room/seal_grow` 1.6; `minimap/tick` 1.0; `player/hud/tick` 1.0; `mboss/guardian/rig/spawn_hidden` 1.0; `room/seal_all` 0.3; `mboss/bars_show` 0.2; `room/seal_swell` 0.1; `mboss/body_setup` 0.1; `mob/setup` 0.1
worst tick (#29): {'cmds': 3939, 'scans': 149, 'visits': 33697, 'near': 28, 'nbt_r': 22, 'nbt_w': 3, 'nbt_wc': 2, 'pnbt_r': 7, 'macro': 8, 'macro_new': 7, 'summon': 31, 'blocks': 93976, 'fills': 677, 'particle': 2, 'sound': 2, 'text': 9, 'tp': 9, 'attr': 15, 'if_items': 52, 'pkt': 64}; top: `room/tick` 2676; `room/combat_tick` 2355; `room/combat_wait` 2352; `room/mob_wave` 2348; `mboss/start` 2343; `mboss/start_go` 2332; `mboss/arena/ensure` 1683; `mboss/arena/build` 1678

#### mid-boss fight (파수꾼)
per tick avg (max): cmds 2125.3 (3089), scans 148.0 (259), visits 36992.4 (65005), near 42.5 (54), nbt_r 19.4 (32), nbt_w 3.0 (30), nbt_wc 1.7 (29), pnbt_r 3.0 (3), macro 6.3 (51), macro_new 0.4 (7), summon 1.0 (28), kill 1.1 (17), particle 3.7 (43), sound 0.7 (7), text 7.8 (13), tp 9.6 (39), attr 2.0 (3), items 0.2 (13), if_items 53.2 (95), pkt 18.2 (80)
engine share (outside the boss engine): 1607 commands a tick; module {'rlk:mboss/main': 518.8133333333334}
top functions, inclusive commands a tick (self): `player/tick` 612 (67); `mboss/main` 519 (6); `mboss/world` 513 (21); `view/tick` 354 (33); `room/tick` 322 (19); `mboss/bars` 297 (17); `room/seal_all` 295 (54); `bossui/draw` 259 (32); `room/seal_tick` 241 (240); `view/aim` 223 (7); `view/aim_step` 214 (214); `items/hook/tick_player` 183 (170)
unbounded @e scans a tick by function: `tick` 26.1; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `room/tick` 6.0; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0
entity NBT reads + writes a tick by function: `player/def/input` 4.0; `combat/mshield_tick` 4.0; `tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `mboss/guardian/rig/face/track` 1.3; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0
packet-making commands a tick by function: `mboss/bars` 6.0; `player/apply_attributes_macro` 2.0; `combat/text_tick` 1.4; `player/hud/tick` 1.0; `minimap/tick` 0.5; `combat/swing1` 0.4; `combat/swing2` 0.4; `room/seal_all` 0.3; `view/xhair` 0.2; `view/move` 0.2
worst tick (#11): {'cmds': 3089, 'scans': 154, 'visits': 37914, 'near': 49, 'nbt_r': 17, 'nbt_w': 7, 'nbt_wc': 4, 'pnbt_r': 3, 'macro': 51, 'macro_new': 2, 'summon': 1, 'particle': 2, 'text': 8, 'tp': 13, 'attr': 2, 'items': 13, 'if_items': 94, 'pkt': 39}; top: `player/tick` 1410; `mboss/main` 605; `mboss/world` 599; `items/equip_scan` 520; `view/tick` 378; `room/tick` 351; `engravings/scan` 345; `mboss/bars` 334

#### 홍련 fight: before it (arena build, entry) — 54 ticks from the test command to the first fight tick
per tick avg (max): cmds 1904.7 (6507), scans 124.4 (242), visits 25014.3 (51170), near 25.4 (36), nbt_r 14.5 (32), nbt_w 3.2 (17), nbt_wc 3.1 (15), pnbt_r 3.6 (7), macro 1.5 (19), macro_new 0.3 (11), summon 1.3 (44), kill 0.1 (3), blocks 12708.8 (49023), fills 173.9 (2450), particle 3.0 (7), sound 0.2 (5), text 2.2 (7), tp 5.8 (32), attr 2.4 (16), if_items 52.3 (60), forceload 0.0 (1), pkt 12.3 (91)
top functions, inclusive commands a tick (self): `player/tick` 598 (68); `mboss/arena/job_tick` 501 (4); `mboss/arena/hr_field/tick` 497 (19); `room/tick` 252 (20); `view/tick` 238 (34); `items/hook/tick_player` 183 (170); `minimap/tick` 121 (15); `view/aim` 111 (5); `view/aim_step` 106 (106); `room/seal_all` 96 (16); `mboss/arena/hr_field/s/3` 92 (92); `room/seal_tick` 80 (66)
unbounded @e scans a tick by function: `tick` 27.1; `items/hook/tick_world` 21.0; `element/tick_world` 9.0; `view/tick` 7.0; `combat/atkblock_manage` 7.0; `room/tick` 6.9; `combat/text_tick` 4.0; `element/core_gc` 4.0; `combat/mshield_tick` 4.0; `room/fall/tick` 3.0
entity NBT reads + writes a tick by function: `player/def/input` 3.0; `room/rift/fx/arc` 2.2; `tick` 2.0; `combat/mshield_tick` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `view/av_tick` 1.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0
packet-making commands a tick by function: `room/rift/fx/arc` 2.1; `player/apply_attributes_macro` 2.0; `room/rift/fx/rim` 1.5; `minimap/tick` 1.0; `player/hud/tick` 1.0; `room/rift/fx/open` 1.0; `boss/scarlet/rig/spawn` 0.6; `room/seal_spawn` 0.4; `room/seal_grow` 0.4; `room/rift/t/enter` 0.4
worst tick (#3): {'cmds': 6507, 'scans': 123, 'visits': 23439, 'near': 36, 'nbt_r': 15, 'nbt_w': 6, 'nbt_wc': 6, 'pnbt_r': 4, 'macro': 1, 'blocks': 46025, 'fills': 2450, 'particle': 5, 'text': 3, 'tp': 5, 'attr': 2, 'if_items': 52, 'pkt': 16}; top: `mboss/arena/hr_field/tick` 5061; `mboss/arena/hr_field/s/3` 4962; `tick` 1435; `player/tick` 658; `view/tick` 260; `room/tick` 198; `items/hook/tick_player` 183; `view/aim` 134

#### 홍련 fight
per tick avg (max): cmds 1445.6 (2232), scans 146.9 (173), visits 38221.2 (45063), near 3.1 (4), nbt_r 15.7 (21), nbt_w 3.9 (10), nbt_wc 2.5 (9), pnbt_r 3.0 (3), macro 1.4 (44), macro_new 0.1 (2), summon 0.1 (1), kill 0.1 (1), particle 3.4 (16), sound 0.2 (3), text 0.5 (1), tp 3.4 (8), attr 2.0 (2), items 0.1 (11), if_items 30.7 (77), pkt 8.9 (29)
engine share (outside the boss engine): 1165 commands a tick; module {'rlk:mboss/main': 280.70666666666665}
top functions, inclusive commands a tick (self): `player/tick` 594 (68); `mboss/main` 281 (6); `mboss/world` 275 (21); `room/tick` 238 (20); `mboss/body_tick` 210 (5); `mboss/intro_shell` 205 (2); `mboss/d/intro_tick` 203 (13); `boss/scarlet/intro_tick` 190 (11); `items/hook/tick_player` 183 (170); `room/seal_all` 150 (29); `boss/scarlet/seq/intro/tick` 126 (12); `room/seal_tick` 121 (120)
unbounded @e scans a tick by function: `tick` 26.1; `items/hook/tick_world` 21.0; `mob/hb_cleanup` 18.0; `element/tick_world` 9.0; `char/cine/hide` 9.0; `combat/atkblock_manage` 7.0; `room/tick` 6.0; `mboss/cam/veil` 5.0; `combat/text_tick` 4.0; `element/core_gc` 4.0
entity NBT reads + writes a tick by function: `boss/scarlet/rig/follow` 4.0; `room/rift/fx/arc` 2.2; `tick` 2.0; `player/def/input` 2.0; `combat/atkblock_poll` 2.0; `combat/atkstrike_poll` 2.0; `player/tick` 1.0; `player/health_tick` 1.0; `player/hunger` 1.0; `combat/atkblock_manage` 1.0
packet-making commands a tick by function: `room/rift/fx/arc` 2.2; `player/apply_attributes_macro` 2.0; `room/rift/fx/rim` 1.5; `room/rift/fx/open` 1.0; `minimap/tick` 0.5; `combat/swing1` 0.4; `combat/swing2` 0.4; `room/seal_all` 0.2; `combat/input/poll_attack` 0.1; `mboss/cam/grid` 0.1
worst tick (#108): {'cmds': 2232, 'scans': 156, 'visits': 40259, 'near': 4, 'nbt_r': 19, 'nbt_w': 2, 'nbt_wc': 1, 'pnbt_r': 3, 'macro': 44, 'summon': 1, 'kill': 1, 'particle': 10, 'sound': 2, 'tp': 5, 'attr': 2, 'items': 11, 'if_items': 77, 'pkt': 26}; top: `player/tick` 1253; `items/equip_scan` 520; `engravings/scan` 345; `engravings/info_build` 294; `mboss/main` 276; `mboss/world` 270; `engravings/info_bucket_loop` 242; `combat/atkblock_manage` 232

## 3. What this says about the three stutters

### 3.1 Walking in the lobby
The server does the same work standing and walking (table rows 1 - 4). Nothing in the per-tick path grows with movement
except `view/move` (6 NBT reads + 2 writes, lane ZV). The lobby's fixed load is high for an idle scene (1 400 - 1 600
commands, 17 000 - 25 000 entity visits, 3 player NBT reads), which fits the video's 14 ms average with 9 ms floor, but it does
not explain a stutter that appears only when walking.

### 3.2 Fights
The command side grows by about 237 commands and 7 600 entity visits per mob per tick. When this section was first written I
judged that too small for the video's +25 ms and suspected work outside the functions (path search with `follow_range` 128,
entity tracking, block changes). **The lead's real-server measurement (`z_prof.md`) says otherwise, and it is the better
evidence**: with 8 mobs the functions are 90 % of the server thread, entity NBT reads and writes 28-32 %, `@e` selectors
11-21 %; about 0.85 ms per custom mob per tick. So the fight cost *is* the command side, weighted by the dear kinds: a
`Health` read 33 µs, a display write 14 µs, a text write 8 µs, against 1-2 µs for a plain command. That is what section 5
went after in this lane's files. What remains per mob is mostly `cm/**` (10).

The spikes inside a fight (video: ten ticks over the line at 「적 출현」, fire patches) are one-tick block and summon bursts:
the wave tick summons every mob of the wave with its rig (48 summons in the profiled tick, `room/mob_wave`, lane ZR now), the
floor wave changes up to 20 500 block positions in a tick, fire patches place `light` and fire blocks.

### 3.3 The door
One tick does the whole build of the zone behind the door (see 2). The fix is not a pure reorder: the build has to leave
that tick. Two ways, both in `room/**` (not my lane this wave; described for the lead):
(a) *build ahead*: when a zone is entered or cleared, build its unbuilt neighbours one per tick in the background
(`room/zone_build` already hides the zone kind; a closed door is opaque), so `room/door_reveal` only steps the door;
(b) *slice*: let `tools/flatten_zones.py` emit each `room/lz/*` in 4 - 6 slices and run one a tick, opening the door on the
last. (a) keeps the door opening on the tick the player arrives. Neither is trace-identical (blocks appear on other ticks).

## 4. Paper: what in the pack assumes an entity is ticked every tick whatever the distance

The pack drives almost everything from functions (display entities, markers and interactions: 5 400 of the 5 700 `summon`
lines), and functions run for every loaded entity on Paper as on vanilla. What relies on the *game* ticking an entity:

- **Mob brains** (husk / zombie with AI: `rlk_cmb`, `rlk_zmob`): walking, the `Motion` knock-back of `mob/knock` and
  `element/run/overload`, gravity, the slowness of `mob/stun`. Paper's entity activation range (default 32 blocks for
  monsters, measured from the *player entity* = the camera above the avatar) ticks farther mobs only now and then: in a large
  room a mob more than 32 blocks from the camera walks in steps and takes knock-back late. The scores (HP, stun, element
  timers) are function-driven and stay exact.
- **Item entities** (gold, sapphire, heal orbs, crystals, dropped items; activation range "misc" 16 blocks): the bounce after
  a kill uses vanilla physics; the flight to the player is `tp` by function and is not affected. Paper can also merge or
  despawn items by its own rules (`PickupDelay:32767` blocks merging on both).
- **Arrows** of `char/bow` / mob archers where they are real arrows (in flight they are always ticked).
- **The seat armour stand** (`rlk_vseat`) and the mannequins (avatar, lures): always near the player, so always active;
  but `paper-world-defaults.yml` `entities.armor-stands.tick: false` (a common "optimisation") would stop the seat.
- **Tracking ranges** (`spigot.yml` `entity-tracking-range`: display 128, other 64, monsters 48, misc 32): nothing in the
  pack is farther than that from the camera in a room; the lobby's far props may pop at 64.
- `view-distance` / `simulation-distance` on the server: the arenas are force-loaded, so they tick regardless.

## 5. What was changed (commits 4c9e43556 and, for ZE-4e, the one after the lead's message about lane ZV)

Every item is a performance change that must leave the game's state the same tick for tick. How that was checked is in 6.1.
`data/rlk/function/` is left out of the paths.

| id | files | what was wasteful | evidence | change | checked |
|---|---|---|---|---|---|
| ZE-1 | `tick.mcfunction` 51-59, new `mob/outside` | lines 51-52 made **every living entity in any loaded chunk** a pack mob (bars, click shield, `mob/tick` every tick): the flat world's sheep and chickens | lead's measurement (`z_prof.md`): 13 animals = 600 of 1 733 idle commands; here 12 animals: idle trace 1 833 commands, 88 entity-NBT commands | both lines select inside a box only (below); every 10 ticks a `rlk_mob` outside the box is let go (`mob/outside`: vanilla `max_health` / `knockback_resistance` / `follow_range` back to the type's default, the pack's scores and team removed, the tag removed - the bars and the click shield are then removed by the existing clean-ups `mob/hb_cleanup` and `combat/mshield_tick`) | the one change that is **allowed to differ outside the box** (lead's decision). Inside: trace equal. Real server: idle 12 → 0 pack mobs, 1 833 → 1 002 commands, the three fight sections hold the same custom mobs minus the 12 animals |
| ZE-2 | `mob/shield_ensure`, new `mob/shield_sync`, `shield_new`, `shield_new_end` | three passes over the nearby click shields per mob per tick (find, teleport, mark), each comparing `msid`; a teleport every tick even when the mob stands still | real-server trace: 20 commands per mob per tick in `mob/shield_ensure`; the teleport is a position packet per mob per tick (2.2) | one pass (`shield_sync`: found flag, teleport **only if the shield is not already exactly at the mob**, mark); a new shield is summoned at the mob and only marked | trace equal; real server: `mob/shield_ensure` 20 → 14 commands per mob per tick |
| ZE-3 | `mob/tick`, new `mob/hb_w`, `mob/hb_txt`, `mob/hb_spawn`, `load` (objectives `hbW` `hbH` `hbM`) | the bar's width (`store result entity` on a block display: the entity's whole NBT read and written; 14 µs in the lead's bench) and the HP text (a macro call + a text-display write, 8 µs) were written **every tick for every mob**, changed or not | sim: 4.8 NBT writes and 1.1 macro calls per mob per tick; real-server trace: 37 macro calls a tick idle (12 animals) | the mob remembers what was written last (`hbW`, `hbH`, `hbM`) and writes only on a change; `mob/hb_spawn` (the only place that makes a bar) clears the three so a new bar is written once. The unused `rlk:hb lv` store in `mob/tick` is gone (`mob/hb_lv` writes its own) | trace equal (the bars' NBT is part of the compared state); sim: NBT writes per mob per tick 4.8 → 2.7 (the rest is the rigs, `cm/**`), macro calls 1.1 → 0.1 |
| ZE-4a | `player/tick:15` | `execute unless data entity @s active_effects[...]` serialises the whole player (inventory, attributes ...) every tick to learn that night vision is still there (over 100 µs in the lead's bench) | javap `MobEffectInstance.update`: giving the same infinite effect again changes nothing and returns false (no packet); bench here: 0.4 µs | plain `effect give ... infinite 0 true` every tick | trace equal incl. the scenario where the effect is cleared (6.1) |
| ZE-4b | `player/hunger`, new `player/hunger_nbt`, `load` (objective `foodC`, criterion `food`) | `data get entity @s foodLevel` every tick | javap `ServerPlayer.doTick`: after the player's own tick the game sets every `food` objective to the food level | the line reads `foodC`; while that score does not exist yet (objective added while the player is online and the bar has not changed since) the old NBT read runs (`hunger_nbt`) | trace equal incl. a food drop (6.1) |
| ZE-4c | `player/health_tick`, new `player/health_calm`, `load` (objectives `hpDmg` = statistic `damage_taken`, `hpDth` = `deathCount`, `hpOk`) | `data get entity @s Health 100` every tick, only to notice that the camera player was hurt by the game | javap `Player.actuallyHurt`: every hurt that lowers health raises `damage_taken` by round(damage × 10) (not for the 3.4e38 of `/kill`, hence `deathCount`) | the read is skipped while: the last read saw full health (`hpOk`), no `damage_taken` and no death since, not dead, and it is not the tick's every-10th beat (a safety read twice a second, for a hurt under 0.05 points - which the statistic rounds to 0 - or a server plug-in that changes health without the statistic). In a skipped tick `health_calm` does what the rest of the function does at full health | trace equal incl. hurts of 3, 0.3, 5 and 1 points, one of them on a safety-read tick (6.1). Not covered by the simulator: death and respawn (read by eye against the code: `dead 1` and `deathCount` both force the read) |
| ZE-4d | `tick.mcfunction:116`, new `player/dash_prev` | two `data get entity <body> Pos[n]`: the avatar's whole NBT twice a tick (25 µs each in the lead's bench; the body is the player itself when there is no avatar: over 100 µs each) | - | one marker summoned at the body, its `Pos` copied to storage `rlk:pos`, two storage reads, the marker killed in the same tick (never sent to a client) | trace equal (`dashPX` / `dashPZ` are compared; the simulator's storage read had to be made to floor like the game - it truncated, one off for negative coordinates) |
| ZE-4e | `view/move:61-62` (free for this lane by the lead's message), `minimap/signature:2-3` (generator `tools/build_minimap.py`), new `util/pos_at` | the avatar's `Pos` read twice every tick for the walk (`#ax` / `#az`) and the body's `Pos` twice every second tick for the minimap cell. After lane ZV's change the avatar carries its 11 rig displays as passengers and one read serialises all of them: 99-125 µs a read (ZV's measurement) | lead's message; sim: `view/move` 6 NBT reads a tick | a marker summoned at the avatar for the tick (`util/pos_at`: `Pos` → storage `rlk:pos p`, killed at once); `data remove storage rlk:pos p` first, so that without an avatar the reads fail to 0 exactly as the old ones did | trace equal (lobby ×2, the run, the player-state scenario: `#ax` / `#az` / `#cx` / `#cz` and everything computed from them are compared); `hr/tests` `test_vi` 208/208, `test_wi`, `test_body` drive `view/move` in their own simulator. Not measured on the real server (done after the sessions of 6.3) |
| ZE-5 | `lobby/obj/aim_step`, new `lobby/obj/aim_skip` | the lobby's aim ray: 50 steps of 0.35 blocks every tick, each asking for a lobby object within 1.0 | sim: 249 commands a tick in the lobby; real server 189-199 | where no object is within 4.5 blocks of the ray point, the next nine steps (3.15 blocks) cannot come within 1.0 of one: ten steps at once | trace equal; real server `lobby/obj/aim_step` 189 → 44-57 commands a tick |
| ZE-6 | `combat/healorb_absorb:1` | comment said "체력 2 회복"; the code heals `#orbHealPct` (10 %) of max HP, as README says | text against code | comment only | - |

### 5.1 The box of ZE-1 and why

`x=-192,dx=1280,y=120,dy=400,z=-192,dz=384` (x -192 … 1089, y 120 … 521, z -192 … 193), in the overworld (the tick function's own dimension; a box makes a selector look only there).

| what the pack builds | x | y | z | source |
|---|---|---|---|---|
| dungeon grid (rooms, doors, zones) | -64 … 63 | 186 … 230 | -64 … 63 | `room/**` absolute coordinates |
| the fall under the dungeon (`room/fall/tick`) | -64 … 63 | 120 … 196 | -64 … 63 | its own box |
| lobby and its side rooms (level-up, inventory, codex) | 80 … 134 | 188 … 208 | 0 … 64 | `lobby/build`, `lvup`, `invd`, `codex` |
| arenas: plaza, az_cavern, ap_oasis, cp_test, tk_lift, fl_ruins, hr_field | 176 … 928 | 190 … 250 | -40 … 56 | `mboss/arena/**`, `boss/**` |
| map room and the ghost dump | 1 000 000 | 297 … 400 | 1 000 000 | `view/map_room`, `player/def/fx/ghost_out` — **not in the box**: what lives there carries `rlk_mapv` / `rlk_pet`, which lines 51-52 already excluded |

So the pack's own space is x -64 … 928, y 120 … 250, z -64 … 64. The box adds 128 blocks on every horizontal side (knock-back, a mob carried by a pattern, the arena rims) and reaches 270 blocks above the tallest arena; its floor is the lowest y the pack itself handles (the fall). Natural terrain (sea level 63, the flat world's -60) is below the floor everywhere, so the world's animals and monsters stay what they are even right under the lobby. A selector with a box only visits the entity sections that the box touches; the y range is free, the x range costs per section column, so the box was kept to what is needed rather than "the whole world above y 120".

What differs outside the box, on purpose: a living entity there is no longer given 1 024 health, a bar, a click shield, the pack's team; one that an older version already turned into a pack mob is turned back within half a second. A pack mob that leaves the box (falls below y 120 somewhere other than the dungeon's fall, which removes it itself) stops being a pack mob and dies in the void like any entity.

### 5.2 Looked at and not changed

| what | cost | why not |
|---|---|---|
| `scoreboard players reset * snd` (`tick.mcfunction:3`) | 68 µs (lead's bench; it walks all 1 267-1 315 score holders) = 0.6 % of the idle tick | the cheap form is a flag set by every writer of a `snd` score and a reset only when the flag is up. The writers are the 430 `snd/f*` (mine), `combat/confirmed_hit_sound` (mine) and 55 generated files `cm/c2/snd/*`, `cm/c3/snd/*` (`tools/build_ch2_mobs.py`, `build_ch3_mobs.py`: not lane ZE). A writer that does not set the flag would mute its sound for good after the first play, so it cannot be done from one lane. Proposal for the lead: `scoreboard players set #sndD tmp 1` as a second line in each writer, and line 3 becomes `execute if score #sndD tmp matches 1 run function rlk:snd/clear` (reset + flag 0). Under the brief's 1 % line either way |
| `data get entity @s Health` per pack mob per tick (`mob/tick:14`) | 33 µs per mob per tick = about 4 % of a mob's 0.85 ms | the only way to see a vanilla hit on a mob (fire, fall, a sweep) in the same tick. There is no statistic or criterion for a non-player. Reading every 2nd tick would halve it and delay such a hit by one tick: a behaviour change, not done. **Design question for the lead** |
| guard selectors without a type in my lane (`tick.mcfunction` 22 a tick, `mob/hb_cleanup` 18 in a fight, `element/tick_world` + `core_gc` 13, `combat/atkblock_manage` 7, `text_tick` 4, `mshield_tick` 4, `shop/tick` 3, `lobby/tick` 3) | 3.8 µs each at 210 entities (lead), 1.75 with a `type=` (my bench): about 0.15 ms of the idle tick saved in total (1.4 %), each one far below 1 % | each needs proof that every carrier of the tag is of the named type (about 70 selectors, a dozen tags that several modules summon). Left; the list is here for a later round |
| `combat/mshield_tick`, `player/def/input`: 2 + 1 NBT reads per interaction entity per tick | interaction NBT is small: 1.6 µs a read (bench) | under 1 % |
| `minimap/facing:2`: `data get entity <player> Rotation[0]` every second tick while the minimap shows | over 100 µs a read (lead) = about 0.05 ms a tick, 0.4 % | under 1 %; the marker form of ZE-4d would do it (a marker summoned `rotated as` the player does not take the rotation, it needs a `tp @s ~ ~ ~ ~ ~` first) |
| `minimap/draw` (1 453 commands) forced every 40 ticks by `minimap/tick` (`#mmAge`) | about 36 commands a tick averaged | the forced redraw is the minimap's repair path; removing it changes behaviour |
| `combat/apply`: `data merge entity @s {InvulnerableTime:0s,HurtTime:0s}` on every hit | 29 µs a hit (bench) | changes vanilla invulnerability frames if removed; not per tick |
| `follow_range` 128 on every pack mob (`mob/setup:12`, `room/mob_init:48`) | unknown here (path search; the lead's JFR puts functions at 71-90 % of the tick, so this is not the main cost) | a behaviour value |

## 6. After

### 6.1 Same behaviour: the trace comparison

`tools/dev/sim/ze/ztrace.py <unchanged tree> <fixed tree>` runs the same scripted scenarios on both trees and compares, after
every tick, every entity (type, tags, position, rotation, motion, NBT, team, vehicle, attributes, effects, the player's
inventory), every score, all storage, the chat / title output, the scheduled functions and every changed block. Unchanged tree =
`git archive 3a01dad1e`. Result on the final tree (`--scale 0.4`, and scenario `hp` at full length):

| scenario | ticks compared | result | commands |
|---|---|---|---|
| lobby, 루미네 (idle + walking) | 272 | equal | -10.4 % |
| lobby, 아를레키노 (idle + walking) | 302 | equal | -9.5 % |
| run: room, door, zone entry, wave, fights with 3 / 8 / 15 mobs, kills to the clear | 1 019 | equal | -2.7 % |
| room fight with every element in turn (reactions, timers, icons) | 354 | equal | -2.4 % |
| mid-boss 파수꾼 | 310 | equal | -0.8 % |
| lobby, the camera player hurt by the game (3 / 0.3 / 5 / 1 points), food bar lowered, night vision cleared | 180 | equal | -10.5 % |

The element and mid-boss rows were compared on the tree before ZE-4e (the marker read in `view/move` and the minimap); the
other four rows were compared again with it. The profile of 6.2 and the real-server sessions of 6.3 are also from before ZE-4e
(it removes two more avatar NBT reads a tick and adds five plain commands; the minimap's two reads every second tick likewise).

Left out of the comparison, because they are the fixes' own bookkeeping and nothing else reads them: objectives `hbW` `hbH`
`hbM` `foodC` `hpOk` `hpDmg` `hpDth`, `#hbD tmp`, `#food tmp` (only `player/hunger` read it), storage `rlk:hb` (read only by
`mob/hb_num` / `mob/hb_lv`, which are called with it) and `rlk:pos` (new). 홍련's scenario was not rerun in the trace tool (its
engine share is the same lines as the mid-boss's); its profile row below is from the fixed tree.

Limits of this check, plainly: it is a simulator, not the game. It has no animals outside the box (ZE-1's outside part is
checked on the real server, 6.3), no death / respawn of the camera player, and the game facts ZE-4 rests on were read from the
server jar with `javap` and modelled, not observed in a client.

### 6.2 Simulator profile, before → after (per tick)

| scenario | entities | commands | unbounded @e | entities walked | NBT reads | NBT writes | player NBT reads | macro calls | packet cmds | worst tick: commands · blocks · summons |
|---|---|---|---|---|---|---|---|---|---|---|
| lobby idle (루미네) | 164 | 1393 → 1240 | 105 → 100 | 17130 → 16344 | 13 → 12 | 0.0 → 0.0 | 3.0 → 0.1 | 1.4 → 1.4 | 3.8 → 3.8 | 2056 → 1902 · 0 · 1 |
| lobby walk (루미네) | 164 | 1415 → 1297 | 119 → 114 | 19358 → 18572 | 19 → 18 | 2.0 → 2.0 | 3.0 → 0.1 | 2.3 → 2.3 | 7.8 → 7.8 | 1956 → 1937 · 0 · 1 |
| lobby idle (아를레키노) | 175 | 1568 → 1414 | 134 → 129 | 22893 → 22086 | 16 → 15 | 11 → 11 | 3.0 → 0.1 | 3.4 → 3.4 | 15 → 15 | 2230 → 2076 · 0 · 1 |
| lobby walk (아를레키노) | 175 | 1577 → 1459 | 148 → 143 | 25185 → 24379 | 22 → 21 | 13 → 13 | 3.0 → 0.1 | 4.4 → 4.4 | 27 → 27 | 2130 → 1925 · 0 · 1 |
| room, no fight (standing) | 174 | 1097 → 1101 | 117 → 113 | 20178 → 19374 | 14 → 13 | 0.0 → 0.0 | 3.5 → 0.6 | 1.5 → 1.5 | 4.4 → 4.4 | 2950 → 2954 · 0 · 1 |
| room, no fight (walking) | 174 | 1185 → 1190 | 132 → 127 | 22424 → 21620 | 20 → 19 | 2.0 → 2.0 | 3.5 → 0.6 | 2.2 → 2.2 | 10 → 10 | 2303 → 2307 · 0 · 1 |
| door: the tick it opens (+4 after) | 174 | 1621 → 1626 | 118 → 113 | 20246 → 19459 | 16 → 15 | 0.0 → 0.0 | 3.4 → 0.6 | 1.6 → 1.6 | 5.4 → 5.4 | 2600 → 2604 · 28088 · 1 |
| zone entry (first 19 ticks: seal, floor wave) | 194 | 1773 → 1777 | 124 → 119 | 23316 → 22477 | 18 → 17 | 1.3 → 1.3 | 3.5 → 0.6 | 7.2 → 7.2 | 8.6 → 8.6 | 3121 → 3125 · 20500 · 25 |
| wave spawn (4 ticks around it) | 250 | 2484 → 2490 | 232 → 223 | 55124 → 53151 | 36 → 34 | 37 → 34 | 3.5 → 0.8 | 12 → 11 | 64 → 64 | 3163 → 3222 · 0 · 49 |
| room fight, the wave as spawned (5 mobs) | 282 | 2465 → 2417 | 242 → 238 | 63118 → 62107 | 49 → 48 | 23 → 13 | 3.5 → 0.6 | 6.1 → 1.1 | 44 → 44 | 3919 → 3870 · 0 · 3 |
| room fight 3 mobs | 251 | 2087 → 2060 | 228 → 223 | 53396 → 52445 | 37 → 36 | 15 → 9.3 | 3.5 → 0.6 | 4.7 → 1.7 | 28 → 28 | 3523 → 3494 · 0 · 5 |
| room fight 8 mobs | 353 | 3283 → 3201 | 279 → 274 | 87306 → 86162 | 66 → 65 | 40 → 24 | 3.5 → 0.6 | 10.0 → 2.0 | 44 → 44 | 5391 → 5307 · 27 · 23 |
| room fight 15 mobs | 485 | 4932 → 4777 | 349 → 344 | 144742 → 143347 | 107 → 106 | 72 → 42 | 3.5 → 0.6 | 18 → 2.8 | 93 → 93 | 7166 → 7009 · 27 · 26 |
| kills until the room is clear (15 mobs at 1 HP) + 30 ticks | 399 | 3854 → 3749 | 303 → 298 | 107657 → 106424 | 82 → 81 | 50 → 30 | 3.5 → 0.6 | 13 → 2.4 | 68 → 68 | 6991 → 6889 · 27 · 26 |
| mid-boss fight (파수꾼): before it (arena build, entry) | 232 | 1676 → 1680 | 119 → 114 | 26138 → 25225 | 16 → 15 | 1.8 → 1.8 | 3.6 → 0.7 | 2.2 → 2.2 | 8.2 → 8.2 | 3935 → 3939 · 93976 · 32 |
| mid-boss fight (파수꾼) | 269 | 2121 → 2119 | 148 → 143 | 36992 → 36007 | 19 → 18 | 3.0 → 3.0 | 3.0 → 0.1 | 6.3 → 6.3 | 18 → 18 | 3085 → 3081 · 0 · 29 |
| 홍련 fight: before it (arena build, entry) | 208 | 1901 → 1905 | 124 → 120 | 25014 → 24144 | 15 → 14 | 3.2 → 3.2 | 3.6 → 0.7 | 1.5 → 1.5 | 12 → 12 | 6503 → 6507 · 49023 · 45 |
| 홍련 fight | 278 | 1442 → 1443 | 147 → 142 | 38221 → 37219 | 16 → 15 | 3.9 → 3.9 | 3.0 → 0.1 | 1.4 → 1.4 | 8.9 → 8.9 | 2228 → 2229 · 0 · 2 |

Both columns are from the final simulator (the unchanged tree was profiled again with it; section 2's table is the first run and
differs by about 4 commands a tick: the simulator then did not refill the camera player's vanilla health, so the health tick
ran its hurt branch every tick). Commands are not the cost; the dear kinds are. Per pack mob per tick (15-mob row minus
3-mob row, over 12): commands 237 → 226, entity NBT writes 4.8 → 2.7, macro calls 1.1 → 0.1, NBT reads 5.8 → 5.8 (the `Health`
read stays; the rest are the rigs' and the click shields'). Player NBT reads 3.0 → 0.1 in the lobby (the safety read); in a room
0.5 more remain: `minimap/facing` reads the player's rotation every second tick (5.2). The door, zone-entry, arena-build and
wave rows are unchanged: those ticks are `room/**` and the arena slices.

### 6.3 Real server (the lead's tools, `tools/dev/prof`)

Script: `s_fight.txt` with the bot turned to face into the lobby (`look 180 5`: on a fresh world it stands at 93.5 / 32.5 facing
the wall at z 36, and `cm/test` then spawns the mobs outside the lobby, where they fall into the void - that is why my first
session had none). World: fresh for every session, flat, fixed seed. Sections: idle lobby; then `cm/test` mobs in three steps
(the avatar is killed during the first fight section, so "8" and "15" are with the player down, as in `z_prof.md`). Of the 3 / 8 /
15 mobs asked for, 2 / 7 / 14 are alive when counted, in both trees.

**One traced tick (`debug function rlk:tick`), exact and independent of the machine's load:**

| section | pack mobs before → after | commands | entity-NBT commands | of them writes | macro calls | `@e` without type or distance |
|---|---|---|---|---|---|---|
| idle lobby | 12 (all animals of the world) → 0 | 1 833 → 1 002 | 88 → 12 | 62 → 2 | 37 → 1 | 273 → 219 |
| + 3 `cm/test` mobs | 14 → 2 | 2 074 → 1 272 | 118 → 28 | 85 → 11 | 43 → 3 | 277 → 229 |
| + 8 | 19 → 7 | 2 890 → 2 225 | 175 → 69 | 134 → 42 | 61 → 12 | 343 → 268 |
| + 15 | 26 → 14 | 4 009 → 3 071 | 231 → 106 | 174 → 62 | 96 → 24 | 414 → 329 |

(sessions 2 and 3: before 1 251-1 720 / 2 119-2 203 / 2 392-2 539 / 3 494-3 721 depending on how many animals had spawned by
then; after 1 008 / 1 233-1 402 / 2 152-2 194 / 3 248-3 320.) Per function: `mob/tick` 26 commands per mob, unchanged in
count but without the two display writes and the macro on a quiet tick; `mob/shield_ensure` 20 → 14 per mob;
`lobby/obj/aim_step` + `aim_skip` 189 → 65.

The same traces show the new lines doing on the real server what the simulator assumed: `effect give … night_vision` answers
"Unable to apply this effect (… has something stronger)" - nothing changes, nothing is sent; `player/hunger` finds `foodC` set
and gives no saturation; `player/health_tick` takes the calm path (`hpOk` 1, no NBT read) and reads on the every-10th tick and
while the bot is dead; `player/dash_prev` stores `dashPX` 9350 / `dashPZ` 3250 for the body at 93.5 / 32.5; `mob/shield_sync`
teleports only the shields of mobs that moved (`tp` lines in the 15-mob tick 60 → 45).

**Tick time, ms** — three sessions per tree, alternating (before, after, before, after …). The machine is shared with two other
lanes' simulators and load checks, and it shows: the same set-up section (`pre`: join, lobby build) ran at a median of 13.6-15.5 ms
in the three "before" sessions and 11.0 / 22.8 / 24.9 ms in the three "after" sessions. Read the columns as a range, not as a
measurement of the fix.

| section | before: section median (three sessions) | after | before: `tick query` avg / P50 of the last 100 ticks | after |
|---|---|---|---|---|
| set-up (`pre`), for the load of that session | 15.5 · 13.6 · 14.4 | 24.9 · 11.0 · 22.8 | | |
| idle lobby | 12.2 · 11.0 · 11.0 | 12.4 · 8.3 · 12.5 | 11.3 / 11.9 · 11.4 / 10.6 · 18.8 / 10.7 | 12.9 / 12.1 · 9.4 / 7.7 · 14.6 / 12.1 |
| + 3 mobs (player fighting, then killed) | 29.3 · 33.3 · 30.3 | 23.6 · 15.7 · 25.0 | 24.3 / 23.4 · 29.0 / 24.1 · 25.7 / 23.8 | 21.5 / 20.3 · 15.0 / 13.8 · 23.3 / 20.9 |
| + 8 (player down) | 22.6 · 18.9 · 19.0 | 19.4 · 14.4 · 19.3 | 21.9 / 20.2 · 22.0 / 18.9 · 18.4 / 17.2 | 18.5 / 17.4 · 12.6 / 11.9 · 17.8 / 15.5 |
| + 15 (player down) | 32.6 · 24.0 · 25.1 | 19.0 · 19.1 · 24.2 | 34.5 / 31.7 · 23.8 / 22.2 · 23.8 / 22.3 | 16.8 / 16.4 · 21.2 / 20.9 · 28.7 / 27.7 |
| ticks over 50 ms in the four sections together (of about 960) | 79 · 62 · 58 | 16 · 6 · 28 | | |

What I am willing to say from this: in the one "after" session that ran under a load like the "before" sessions (the second:
`pre` 11.0), every section is lower - idle 11.0 → 8.3, 3 mobs about 31 → 15.7, 8 mobs 19 → 14.4, 15 mobs about 25 → 19.1; the
other two "after" sessions ran under a visibly heavier load and still came out at or below the "before" numbers in the fight
sections. The lead's quiet-machine figures (idle 10.7, 15 mobs 23.3) should be re-measured there for a clean number; the script
is `$S/cb/ze/s_fight.txt` (= `tools/dev/prof/s_fight.txt` with `look 180 5` and without the `sh` lines) and the runner
`$S/cb/ze/prof_run.sh <pack root> <tag> <script>`.

What the unit costs predict (lead's bench, µs): per animal that is no longer a pack mob 33 (`Health` read) + 14 (bar write) +
8 (text write) + about 45 plain commands = roughly 0.1 ms, so 12-13 animals ≈ 1.2-1.4 ms of the 10.7 ms idle tick; the player's
three NBT reads over 0.3 ms; per custom mob the bar and text writes and two shield passes ≈ 0.03 ms of its 0.85 ms. The bulk of
a custom mob's cost is `cm/**` (its tick, `cm/vis`, the rig ticks) and the `Health` read, which this lane did not touch.

## 7. Wrongly applied effects: what was read and what was found

Read against README (chapters 3 and 5) and the balance tables: the element reaction table and its priorities, gauge 0.8 and
decay 9.5 s, the internal cool-down (2.5 s / 3 hits), freeze, quicken's duration, superconduct (12 s, +40 %), electro-charged,
burning, bloom / hyperbloom / burgeon, crystallise (15 s, at most 3 shields), gold (2-4 × chapter × 15), sapphires (2), the heal
orb (5 % chance, 10 % of max HP), kill experience (4), damage numbers (16 ticks, 1.92 blocks), the 0.1 s stun, mob level
scaling, the level correction of `combat/lv_mult`, the shield of `element/shield_gain`. All of these match the text, except:

| id | where | text says | code does | which is right | action |
|---|---|---|---|---|---|
| F1 | README 1056 (tunables table) and 1496, 1515 (mob level) | HP = level-1 HP × (100 + 15 × (lv − 1)) %, attack × (100 + 8 × (lv − 1)) %; `#mobLvHp` / `#mobLvAtk` 30 / 8 | `load` 893-903: HP (100 + 30·x + 5·x²/100) % × `#mobHpMul` 400 %, attack (100 + 14·x + 6·x²/100) %, x = lv − 1 (`#mobLvHp` 30, `#mobLvHp2` 5, `#mobLvAtk` 14, `#mobLvAtk2` 6) | the code: the balance simulators (`tools/dev/sim/bal`) read these registers from `load`, and README 3737 names the quadratic constants | **README lines for the lead** (I may not edit README): 1056 → "30 / 14 (+ `#mobLvHp2` 5, `#mobLvAtk2` 6: x² 항)", 1496 and 1515 → the two formulas above |
| F2 | README 1136 (level correction) | 몹이 받는 피해 × (플레이어 레벨 + 100) / ((플레이어 레벨 + 100) + (몬스터 레벨 + 100)), 같은 레벨이면 절반 | `combat/lv_mult`: the mob's term is 100 + 몬스터 레벨 × `#mobLvDef` / 100 with `#mobLvDef` 150 (`load` 895, 903), so at equal level it is exactly half only at level 1 and below half after (lv 10: 110 / (110 + 115) = 48.9 %; lv 40: 140 / (140 + 160) = 46.7 %) | the code (`load` 895 documents it, README 3737 lists `#mobLvDef`) | **README line for the lead**: 1136 → "… + (100 + 몬스터 레벨 × 1.5)). 같은 레벨이면 절반보다 조금 낮다" |
| F3 | `combat/healorb_absorb:1` | comment "체력 2 회복" | 10 % of max HP (`#orbHealPct`), as README says | the code | comment corrected (ZE-6) |

No wrong value was found in the code itself, so no effect value was changed. One design question, not changed:
`element/shield_gain` sets the shield's element (`shieldEl`) to the new crystal's element even when the larger old shield's HP
is kept - a hydro crystal picked up over a bigger geo shield makes the remaining geo-sized shield a hydro shield.

Not read this round (no time): the mid-boss and boss HUD lines (`bossui/**`), `shop/**` prices, `codex/**` texts, `invd/**`.

## 8. Gates on the final tree

All on the final tree (the commit that holds ZE-4e), unless a row says otherwise.

| gate | result |
|---|---|
| regeneration ×2 (the brief's command line, then `build_minimap.py`, `--resourcepack $S/rp_engine`) | both passes exit 0; pack tree hash `28943ee2…` before, after pass 1 and after pass 2 (= `rp_rel6`); no file differs from the committed tree after either pass. Run once in the worktree before ZE-4e (git clean after both passes) and once, for the final tree, in a plain copy of the committed `roguelike/` compared with `diff -rq` (so that the suites could use the worktree meanwhile) |
| pack files changed | **none** (`diff -rq $S/rp_rel6 $S/rp_engine` empty) |
| `python3 tools/check_mboss_pack.py` | 0 problem(s) |
| load check on the real server (`loadcheck.sh … ze_final2`) | `0 function load failure(s)`, `Done (1.004s)` |
| `python3 -I tools/dev/rplint.py $RP` | 0 problem(s) |
| `python3 -I tools/dev/atlas_px.py $RP` | 13 109 184 px (13.109 M ≤ 13.2 M) |
| `ztrace.py` unchanged tree against the final tree | equal (6.1) |
| `hr/tests`: `ident_hr` | passed (group `round Z ZE`) |
| `hr/tests`: `test_cam` | all checks passed (172 ok) |
| `hr/tests`: `test_seq` | all checks passed |
| `hr/tests`: `test_vi` / `test_wi` / `test_body` / `test_flow` | 208/208 · 220/220 · 329/329 · 40/40 |
| `cb/tests`: `test_cb` / `chainparry` | 418/418 · 117 patterns, 624 / 624 parryable hits perfect |
| `az/tests_cm/test_fw_ap` (drives `mob/shield_ensure`) | all checks passed (before ZE-4e, which does not touch it) |
| `bal/tests/test_bal` | 117/117 (before ZE-4e) |

Suite changes, only where they assert the old lines: `hr/tests/ident_hr.py` has the allow group `round Z ZE` (the 23 files of
section 5); `hr/tests/test_cam.py` D1 reads the `round Z` groups, and D2 (every changed line of `rlk:tick` must be a known
one) knows this lane's lines (the box, `player/dash_prev`) and the old forms they replace. The two merge commits on the branch
were made by `git merge --no-edit` and do not carry the trailer lines (already pushed; not rewritten).

## 9. What only a person in the game can check

1. Walk in the lobby and stand still: the server's tick time in F3 (the lead's 10.7 ms idle) should be lower, most on a world
   with animals near the lobby's x / z.
2. Animals and monsters of the world (anywhere below y 120, or far from the pack's buildings) have no health bar, no level
   text, 20-ish vanilla health again and can be killed normally; ones that had a bar from an older version lose it within a
   second.
3. In a fight: a mob's bar and number change on the tick it is hit, a freshly spawned mob shows a full bar and its number at
   once, a mob that is hidden and shown again (`cm/sb/hide`, `cm/cs/go_under`) has a correct bar when it
   returns, and after `/reload` every bar comes back filled in.
4. Clicking a mob still hits it (the click shield follows a walking mob without lag and stays on a standing one), including the
   big mobs and the mid-boss body; 나루카미's larger shield in the air still works.
5. Night vision never drops (also after dying, after `/effect clear @s`, after milk); the food bar stays full.
6. Vanilla damage to the camera player: none is expected in the F5 view (the avatar takes the hits). If the player is hurt
   by the game anyway (fire, a fall, `/damage @s 3`), the health is refilled in the next tick as before; `/kill @s` → death,
   respawn in the lobby with full health as before.
7. The dodge direction (it uses the body's position of the previous tick: `dashPX` / `dashPZ`) is as before, also at negative
   x / z in the dungeon.
8. The lobby's objects still light up when aimed at from any distance up to 17.5 blocks, and not through nothing.
9. On the Paper server: the same list. ZE-4c relies on the `damage_taken` statistic rising when the player is hurt; if a
   plug-in changes health without it, the safety read still notices within half a second (item 6 then shows a short delay).

## 10. Not done, for other lanes, for the lead

- **Not done in my own lane**: the `snd` reset, the per-mob `Health` read, the guard selectors, the minimap's forced redraw (5.2,
  each with its reason); `bossui/**`, `shop/**`, `codex/**`, `invd/**`, `ditem/**`, `fx/**`, `util/**` were profiled only as part of
  the whole tick (none shows in a top list) and not read line by line; the 홍련 scenario was profiled, not trace-compared.
- **The avatar's NBT after lane ZV's merge** (lead's message: rig displays ride the avatar, every avatar read or write
  serialises them, about 100-125 µs each). Taken: `rlk:tick`'s last-position lines (ZE-4d) and `view/move:61-62`,
  `minimap/signature` (ZE-4e). **Left**: `view/turn:4` (`Rotation[0]` of the avatar: a marker gets its yaw through `tp`, which
  wraps the angle to ±180 - the avatar's stored yaw may not be wrapped, so the same number is not guaranteed; needs a look at
  how `view/turn` uses it), `view/move:99-100` and `view/stop_h` (two `Motion` writes: writes cannot go through a marker; one
  `data modify … Motion set from storage` would halve them but must carry the current vertical speed), `view/av_tick` (the
  avatar's `Health` read every tick - the same problem as the mob's, 5.2), `view/aim_step` 141 commands a tick (the skip of
  ZE-5 works where the ray looks for entities only). The on-demand reads (`player/dodge/away`, `dodge/body`, `dash_dir`,
  `step_body`, `nudge`: two `Pos` reads each when a dodge / step starts) can take `util/pos_at` the same way; not done.
- **Lane ZI** (`items/**`): `items/hook/tick_player` 148 commands a tick, `items/hook/tick_world` 21 selectors without a type a
  tick with nothing to find.
- **Rooms (lane ZR)**: the door and the zone entry (3.3; file and line in 2.3); `run/**` has no open edit from me.
- **Mobs (`cm/**`, generators)**: after this lane's changes the custom mob's per-tick cost is `cm/tick` (31 commands per mob),
  `cm/vis`, the rig ticks with their free parts teleported every tick (the largest packet source, 2.2), `cm/clean` 31 selectors a
  tick; `cm/c2/snd`, `cm/c3/snd` for the `snd` flag (5.2).
- **README lines** (lead): F1 (1056, 1496, 1515), F2 (1136). New in chapter 0 / the engine notes if wanted: the mob box of
  `tick.mcfunction` (a pack mob exists only at x -192 … 1089, y 120 … 521, z -192 … 193 of the overworld: an arena or room built
  outside it needs the box widened in the three lines that carry it), the objectives `hbW` `hbH` `hbM` `foodC` `hpDmg` `hpDth`
  `hpOk`, and that a function which changes a bar's width or text by hand must `scoreboard players reset <mob> hbW` (or `hbH`)
  to have `mob/tick` write it again.
- **Simulator** (`tools/dev/sim/ze`): `zprofile.py` (profile), `ztrace.py` (before / after trace comparison, the gate for any
  later performance change in the tick path), `bench/` (unit costs on the vanilla server without a player).
