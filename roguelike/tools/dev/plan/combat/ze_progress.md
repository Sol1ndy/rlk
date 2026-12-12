# Round Z, lane ZE (engine): progress

Branch `wip/z-engine` from `origin/wip/z` 3a01dad1e. Pack copy: `$S/rp_engine` (no pack file changed so far).
This file is written in two steps, as asked: **part 1 (this commit) = the profile of the unchanged tree**, before any fix;
the fixes, the after numbers, the effect findings and the gates follow below it.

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
The command side grows by about 237 commands and 7 600 entity visits per mob per tick, and the first fight of the video
(5 mobs) is only +1 370 commands, +43 000 entity visits, +35 NBT reads, +23 NBT writes over the empty room. At any plausible
cost per command that is a few milliseconds, not the +25 ms the video shows. So the larger part of the fight cost is very
likely outside the functions. Candidates the lead's JFR can confirm or kill, in the order I would look:

1. **Mob pathfinding with `follow_range` 128** (`mob/setup.mcfunction:12`, `room/mob_init.mcfunction:48`): the game's path
   search visits up to follow range x 16 = 2 048 nodes per search, and a zombie-type mob that cannot reach its target
   (the lure, a held or airborne avatar) searches again every few ticks. Five to fifteen mobs doing this is milliseconds a tick,
   and it comes in bursts - which matches "ten consecutive ticks over the line at 적 출현". Not changed by me: it is a
   behaviour value (a smaller follow range changes when mobs lose the target); reported.
2. **Entity tracking of the free rig parts** (2.2): about 60 moved display entities a tick with 5 mobs, 170 with 15.
3. **Block changes in a fight**: floor wave at entry, the fire patches (`light` blocks and fire: a relight and a section
   re-send per change).
4. The command side itself (this profile): entity walks first (145 000 visits a tick at 15 mobs), then NBT traffic.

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

## 5. Fix candidates in lane ZE (none applied yet in this commit)

Ranked by what the profile says they save, all meant to be trace-identical:

1. Full entity walks by guards that find nothing (`tick.mcfunction` 25 a tick, `mob/hb_cleanup` 18, `element/tick_world` +
   `core_gc` 13, `combat/atkblock_manage` 7, `combat/text_tick` 4, `combat/mshield_tick` 4, `shop/tick` 3, `lobby/tick` 3):
   name the type in the selector (`type=minecraft:marker` ...: the game then walks only that type's list) and share one guard.
2. `mob/tick`: write the bar scale and the bar text only when HP / max changed; `mob/shield_ensure`: one scan instead of three.
3. The three player NBT reads a tick (`player/tick:15` night vision, `player/health_tick:6`, `player/hunger:3`).
4. `combat/mshield_tick` and `player/def/input`: 2 + 1 NBT reads per interaction entity per tick.
5. `minimap/draw`: 1 453 commands per redraw, forced every 20th pass.
6. `lobby/obj/aim`: a 249-command ray every tick in the lobby.

Reported to other lanes rather than changed: the free rig parts and `cm/clean` (mobs), `items/hook/tick_world` 21 walks and
`items/hook/tick_player` 183 commands a tick (ZI), `view/aim_step` 130 - 300 commands a tick (ZV), the door and the floor
wave (rooms), the arena build slices (boss).
