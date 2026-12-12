# Round Z, lane ZR (rooms): progress

Branch `wip/z-rooms` from lane ZE's head b26988551 (the "before" tree of every number below). Pack copy `$S/rp_rooms`:
**no pack file changed** (`diff -rq $S/rp_rel6 $S/rp_rooms` is empty, tree hash 28943ee2… after both regenerations).
1 = what each long tick was made of, 2 = what changed, 3 = before / after, 4 = gates, 5 = deviations from the brief,
6 = decisions left to the lead, 7 = what only a person in the game can check, 8 = suggested README lines.
"simulator" = lane ZE's offline simulator with this lane's scenario (`tools/dev/sim/zr/zrooms.py`); it counts, it does not
time. "real server" = the 26.3 server with the bot (`tools/dev/prof`), on this shared 4-vCPU machine: read the
milliseconds as ratios inside one session, never as absolute values.

## 1. What each long tick was made of (tree b26988551)

| case | what ran in the one tick | simulator (block writes in the tick) | real server (tick max; session median 10-24 ms) |
|---|---|---|---|
| door | `room/tick` -> `door_reveal` -> `zone_build` -> the whole `room/lz/<fn>_<theme>` | 28 067 for the 3-cell zone `first2_2` | 221-505 ms for a 4-cell zone, 101-254 ms for a 1-cell zone |
| run start (first map) | `room/gen` builds zone 1 the same way | 9 537 | 347, 473 ms |
| map change | `room/clear` erases every built cell (4 fills of a 20 x 45 x 20 column each) and `room/gen` builds zone 1 | 17 355 (2 zones were built), 92 517 positions walked | 145-342 ms |
| run end | `run/end` -> `room/clear`: the same erase, plus the teleport to the lobby | 2 143 (one 1-cell zone) | 78, 88 ms, then 44 / 39 |
| wave | `combat_wait` -> `mob_wave` -> `mob_loop`: every mob of the wave with its rig in one tick, and the mobs' first tick right after | summons 49, then 39 in the next tick (5 mobs) | 131 + 107, 80 + 63, 87 + 84 ms (6-7 mobs); a loaded stretch 181 / 175 / 156 |
| zone entry | `zone_enter`: doors redrawn, 24 seal displays per sealed door, then the floor wave for about 10 ticks | entry tick +1 770 commands, 25 summons; the floor wave changes at most 233 blocks a tick but its `fill ... replace` walks 6 137 positions a tick (112 183 in all) | three ticks of 26-48 ms; never the worst tick of a session |

Why a zone build was that dear: the first section of every build file wrote most blocks two or three times (a
20 x 10 x 20 box of wall block per cell, the same box of air, the whole wall-top layer and its inside as air again): on
average 21 150 block writes to leave 3 635 blocks (all 2 160 files: 41.4 M writes for 20.6 M that stay written once).
On this server one block change costs 3-6 us on the main thread when nobody watches the chunk (JFR: heightmap, sky-light
sources, the light task, neighbour shapes 18 %, `sendBlockUpdated` 12 %); with a player next to it a build tick costs more
than its block count says (packets and light per touched chunk) - see 3, the note under the table.
After a wave is out, the tick stays at 30-40 ms while 6-7 mobs live (median 10-15 without): that is the per-mob cost of
the engine path, lane ZE's subject, not changed here.

## 2. What changed

Generator (`tools/flatten_zones.py`, standard library only; the second step runs on every `room/lz/*` file, the file
count stays 2 160):

- **cheaper**: every plain fill of a build's first section is cut down to the part no later fill of that section
  overwrites (exact box subtraction, only against later fills that overlap it by 64 blocks or more): each position is
  written once. 13 572 fills cut, 20 734 218 block writes saved over all files. 52 files that no layout uses have no
  wall top and are left as they are.
- **sliced**: every command carries a guard `execute if score #zs room matches <k> ...`, the file ends with
  `return <n>`; one call builds slice k and answers the slice count. Slices are runs of lines in the old order, cut by a
  budget (`SLICE_BUDGET` 1 200 block changes counted by replaying the build, 2 per command, 0.02 per position walked),
  never where a fluid or a falling block placed so far still waits for a later line to hold it.
- **door slice**: the last slice is built when the door opens, not ahead. It holds every prop with a block at y >= 211
  (above the 10-block walls: 1 031 tall trees in the 2 028 files the layouts use, 30 % of those files have one) and every
  later prop that touches one of their blocks or the block under it; those lines move to the end in their old order
  (1 468 lines in 663 files). No fill or setblock line is moved.
- Zones the layouts use (2 028 files): 3-13 slices - 816 files have 3, 13 files have 13 - i.e. at most 12 built
  ahead. `room/lz`: 299 537 -> 320 549 lines, 15.0 -> 28.3 MB of text. Second run and `--check`: 0 files.

Functions (all under `data/rlk/function/room/` unless marked):

- Door: `tick` calls `door_near` for a visible closed door with the body within **9 blocks** (was: `door_reveal`
  within 2.6). `door_near` -> `door_pre` (once per door) -> `zone_pre` marks the zone behind (`rlk_zpb`, not a boss zone);
  `zb_tick` (while `#zbOn room` 1, not in a fight) builds one slice a tick of one marked zone (`zb_step` -> `zb_slice`
  -> `zb_fn`), stops before the door slice and redraws the zone's doors. `door_reveal` runs at 2.6 blocks as before;
  while the zone behind is still being built ahead it waits (the door opens when the slices are done). `zone_build`
  -> `zb_rest` builds whatever is left in that tick: only the door slice after a prebuild, everything for zone 1 of a
  map and for tests. Order unchanged: build, `zst` 1, `rift/roll`, `door_step`, then f8 / f9. New objective `zs`
  (slices built; `load`, removed in `uninstall`).
  Reach: 2.6 + 12 slices x 0.43 blocks a tick (the out-of-combat sprint: `#viewWalk` 2159 x 2) = 7.8, plus margin = 9.
  A walk (0.22) or sprint has every slice built before 2.6; a dash straight at the door can arrive first and then waits
  at most the remaining slices (<= 12 ticks).
- Erase: `zone_erase` queues the zone's cells (`rlk:room eq`), `eq_tick` (scheduled, also after the run ended) erases
  one cell a tick and redraws the doors; `zone_clean` (from `zone_build` / `zone_pre`, before anything is built) erases at
  once every queued cell within 20 blocks of the new zone's own cells (`zone_clean_bb`, `eq_near`) - so a zone is never
  built on old blocks, props that hang over a cell edge are not wiped later, and no old tree stands right behind a new
  wall. On the Raiden map zone 1's cells cover the whole box, so everything is erased at once there, as before.
  `clear` also erases a zone that was built ahead but never opened (`zs` >= 1, `zst` 0); `wipe` empties the queue.
- Wave: `mob_wave` keeps the count in `#mobLeft room`; `mob_batch` summons 2 mobs a tick in chapter 1 and one group a
  tick in chapters 2 / 3, starting at the nominal tick; `combat_tick` -> `combat_more` continues on the next ticks and
  does not test for the clear in between; the spawn sound (snd/f0, the c2 / c3 arrive sound) plays once, on the first
  tick, as before. 5-8 mobs appear over 3-4 ticks.
- Tools: `tools/dev/sim/zr/zrooms.py` (the room flow tick by tick: real block writes, positions, commands, summons per
  phase; checks listed in 4), `tools/dev/sim/zr/lz_equal.py` (old tree vs new tree: the build files leave the same
  blocks), `tools/dev/prof/mkzrun.py` -> `s_zrun.txt` (a scripted run for the bot: door, entry, wave, map change, run
  end; a second datapack `zrf` fixes the layouts so two sessions walk the same map - remove it with
  `mkzrun.py --clean`), `tools/dev/prof/mkzbench.py` -> `s_zbench.txt` (zone builds alone: old, new in one tick, sliced).
  `hr/tests/ident_hr.py`: allow-list group `round Z ZR`.

## 3. Before / after

Simulator (same seed, zone `first2_2` theme 3, walk 0.43 blocks a tick from 10 blocks; verified by running it):

| case | before | after |
|---|---|---|
| run start | 9 537 writes in the tick | 2 333 |
| door | one tick of 28 067 writes when the body is 2.26 blocks away | 5 ticks of 1 264 / 1 112 / 922 / 857 / 747 from 8.7 blocks on; the door opens at the same tick with 40 writes (+ the door slice) |
| the zone when the door is open | digest b64765de3e3c29c3, 4 494 blocks | the same digest; highest block of that zone while the door was closed y 210, when open y 212 |
| wave (5 mobs) | summons 49, 39 in two ticks | 19, 39, 24, 8 over four ticks |
| map change | 17 355 writes, 92 517 positions in the tick | 6 410 in the tick, then 1 742 and 1 999; the dungeon 31 ticks later: the same digest d35f43442b8f4c9b |
| run end | all cells in the tick | one cell a tick; 0 dungeon blocks left 40 ticks after the stop (both trees) |
| zone entry | - | unchanged |

Real server, the scripted run (`s_zrun.txt`: layouts first 8 and normal 6; door1 / door3 / door4 open a 4-cell zone, door2
a 1-cell zone). Tick max in the section, in ms, with the section's median in brackets. base1 / new1 and base2 / new3
were made back to back; new1 = door + erase without the wave change, new2 / new3 = the final behaviour (new3 = the final
tree). The machine was loaded by other lanes during base2, new3 and the second half of new2.

| section | base1 | base2 | new1 | new2 | new3 |
|---|---|---|---|---|---|
| start (first map) | 347 (18) | 473 (20) | 82 (15) | 109 (11) | 242 (16) |
| door1 (4 cells) | 330 (17) | 505 (23) | 67 (23) | 50 (13) | 92 (22) |
| door2 (1 cell) | 101 (14) | 254 (24) | 48 (12) | 45 (11) | 82 (26) |
| door3 (4 cells) | 221 (12) | 331 (19) | 32 (14) | 69 (27) | 43 (14) |
| door4 (4 cells) | 168 (11) | 269 (18) | 39 (13) | 67 (19) | 34 (14) |
| wave of 6-7 (first of the session) | 131 / 107 (31) | 181 / 175 / 156 (50) | 135 / 125 (36) | 51 / 50 / 48 / 45 (27) | 82 / 78 / 75 (36) |
| wave of 6-7 (second) | 80 / 63 (18) | 87 / 84 (29) | 72 / 62 (28) | 82 / 80 / 72 (30) | 48 / 44 (+ one 65 later) (29) |
| map change 1 | 206 (10) | 342 (15) | 77 (11) | 138 (22) | 133 (13) |
| map change 2 | 145 (9) | 184 (13) | 89 (12) | 177 (17) | 110 (13) |
| run end | 78 / 44 / 39 (8) | 88 (12) | 36 at the stop, one 67 later (10) | 75 (18) | 67 (11) |
| zone entry | 35, 38 | 140, 60 | 46, 41 | 48, 67 | 42, 28 |
| whole session: ticks over 100 ms | 10 | 14 | 3 | 4 | 6 |

Read as ratios: the door tick went from 15-25 x the median to 2-4 x and is no longer one tick but up to 12 slice ticks
of about +10 to +30 ms each; the first map 20 x -> 5-15 x; the map change 14-23 x -> 6-10 x (still one long tick: zone 1
of the new map and the cells around it are built / erased in the tick of the teleport); the wave's two spawn ticks
3-4 x -> about 2 x over four ticks. The run end did not move on the real server in this script (the map had 5 cells
built; the rest of that tick is `run/end`, the kills and the teleport to the lobby, not profiled) - the erase part is
now bounded to one cell a tick whatever the map size.

Note on the slice ticks: a slice changes about 1 000 blocks and costs +10 to +30 ms here with the player next to it,
while the bench without a watching player (`s_zbench.txt`, JFR) showed slice ticks within the noise of an idle tick. So
the per-tick price of a build near the player is not proportional to blocks (packets and light per touched chunk are
the likely floor); not profiled further. `SLICE_BUDGET` is one constant in the tool if smaller slices are wanted (the
reach in `room/tick` must follow: 2.6 + slices x 0.43).

Zone builds alone (`s_zbench.txt`, one noisy session, median of 4): 4-cell zone old one-tick build 289 ms, new in one
tick 100 ms, sliced worst tick 70 ms; 1-cell zone 54 / 25 / 30.

## 4. Gates (final tree)

| gate | result |
|---|---|
| regeneration (brief order + `python3 tools/flatten_zones.py`) x 2 | exit 0 twice, tree unchanged after each, pack hash 28943ee2289998ae44cdd71a67080e570e98ed2c both times. Made before the door-slice step; after it: `flatten_zones.py` twice (2 160 files, then 0), `bash tools/dev/regen_all.sh . --mobs` once more (0 failures, tree unchanged), `flatten_zones.py --check` 0 files |
| `python3 tools/check_mboss_pack.py` | 0 problems |
| `python3 -I tools/dev/rplint.py $RP` | 0 problems |
| `python3 -I tools/dev/atlas_px.py $RP` | 13 109 184 px (<= 13.2 M) |
| loadcheck (`zr2`) | `0 function load failure(s)`, `Done (` |
| `hr/tests`: `test_flow` | 40/40 |
| `hr/tests`: `test_cam`, `ident_hr` (group `round Z ZR` added), `test_special_hr` | all passed |
| `az/tests_cm/test_chapter.py` (calls `room/zone_build`, `room/clear`, `room/wipe`) | all passed |
| `zr/lz_equal.py <base> <new>` | OK: 2 160 files, 13 030 slices, first sections leave the same blocks (41 355 760 -> 20 621 542 writes), the other lines are the old lines with 1 468 prop lines moved to the door slice and no line that stays touching a moved one, no slice ends on a waiting fluid / falling block, no block above the walls before the door slice (`tall_early 0`) |
| `zr/zrooms.py <new>` (also `--theme 2`) | OK: the door opens, the zone is complete and equal to the base tree's when it opens, nothing of it above y 210 while the door is closed, 0 dungeon blocks 40 ticks after the run end |

Not run: `test_seq`, `test_vi`, `test_wi`, `test_body`, `cb/tests` (nothing under `boss/scarlet`, `mboss/cam`, `player/`,
`view/`, `char/motion` changed). `az/tests_cm/ident.py` fails on thousands of files against its old pin 22ba247 with or
without this lane (stale suite, not a gate). `tools/dev/sim/check_refs.py` / `check_macro.py` are noisy in this setup
and were not used.

## 5. Deviations from the brief, and things left as they are

- `uninstall.mcfunction` (a root file outside the lane's list): two lines (`scoreboard objectives remove zs`,
  `schedule clear rlk:room/eq_tick`). `load.mcfunction`: one line (`scoreboard objectives add zs dummy`).
- `tools/dev/regen_all.sh` does not run `flatten_zones.py`; it was run by hand after the chain (see 6).
- The wave: mobs of the later batches appear 1-3 ticks after the nominal tick, so their own first attack is 1-3
  ticks later than before; the telegraph, the first mob and the sound are on the old tick.
- The map change and the first map still carry one long tick (zone 1 is built and its surroundings erased in the tick
  of the teleport); 2-3 x better, not gone.
- Zone entry: measured, not changed (never over the line in the quiet sessions; the floor wave walks the whole grown
  square every tick - a ring-only fill would cut the positions about 5 x, a small gain).
- Run end: only the erase was spread; the rest of that tick was not profiled.
- Chapter-boss entrance zones (`room/cboss/**`, e.g. `cboss/apep/z1` 420 lines) and the Raiden map
  (`room/raiden/build`) are built in one tick at the door / at the map change as before: not this lane's generators.
- The 174 build files of 29 zones no layout uses were converted too (the tool handles every file); 52 of them have no
  wall top and keep their old first section.
- Effects against README 10 in these paths: none found, none changed.
- The slice ticks are still +10 to +30 ms each here (see the note in 3).

## 6. Decisions left to the lead

1. Add `run tools/flatten_zones.py` to `tools/dev/regen_all.sh` (idempotent, about 10 s)? Today a regeneration of
   `room/lz` by the external builder must be followed by it by hand, as before.
2. The same slicing for `room/cboss/**` entrance zones (through `build_cboss_rooms.py`) and for `raiden/build`?
3. Map change / first map: to remove the last long tick, zone 1 would have to be built over a few ticks while the
   player is held (a short fade) - a visible design change, not done.
4. Wave batch size (2 a tick in chapter 1, one group a tick later) and whether the later batches should rather start
   1-3 ticks before the nominal tick (then no first attack moves later, but mobs appear before the count ends).
5. `SLICE_BUDGET` 1 200 / reach 9 blocks: smaller slices need a longer reach (the prebuild then starts from the middle
   of a 20-block room).
6. `room/lz` grew from 15.0 to 28.3 MB of text (the guards). A shorter guard form would need another mechanism.

## 7. What only a person in the game can check

1. Walking, sprinting and dashing at a closed door: it opens at the same distance as before, with f8 / f9; no hitch on
   the way (the slices also make the client rebuild chunk sections 12 ticks in a row instead of once - client frame
   time was not measurable here). A dash straight at a far door may find it closed for up to about half a second.
2. Nothing of the zone behind a closed door is visible: no tree top over the wall before the door opens (they are built
   in the opening tick now), also with the camera pulled all the way out and the burst zoom, standing on high ground
   next to the wall (geometry says the camera stays under the wall top at y 211 except from terrain 3 blocks high right
   at the wall while looking straight down - before, that view showed the empty black floor, now it would show the
   prebuilt zone).
3. The zone looks the same when the door opens (water and lava pools, sand, trees with the grass and flowers under
   them, torches).
4. A wave: the mobs appear over 3-4 ticks, one spawn sound, the first attacks feel as before.
5. Map change: nothing of the previous map shows over the walls of the new first zone; the G map right after the
   change; walking to the first door immediately after the change (the cells there are erased first).
6. Run end / death, then a new run at once: the dungeon is clean, nothing of the old map is left anywhere (the erase
   goes on for up to about 2 s after the run ended).
7. A map change or run end while the zone behind a door is half built (stand 5-8 blocks from a closed door and leave
   through the menu): nothing is left.
8. Boss rooms, the chapter-boss entrance, the Raiden map and rift zones behave as before.
9. The real numbers on the user's Paper server: the F3 tick chart at a door, at a wave and at a map change.

## 8. Suggested README lines (README not edited)

- 10 (rooms): "A zone behind a closed door is built ahead: from 9 blocks on, one slice of its build function a tick
  (`room/door_near` -> `zone_pre` -> `zb_tick`; objective `zs` = slices built), tall trees in the tick the door opens;
  the door opens at 2.6 blocks as before (`room/door_reveal`), after the last slice."
- 10 (rooms): "`room/lz/*` are sliced by `tools/flatten_zones.py` (guards `#zs room`, `return <n>`): never edit them,
  rerun the tool after regenerating them. `tools/dev/sim/zr/lz_equal.py <old tree> <new tree>` proves a new output leaves
  the same blocks."
- 10 (rooms): "The previous map is erased one cell a tick (`rlk:room eq`, `room/eq_tick`); `room/zone_clean` erases the
  cells around a zone before it is built. A wave is summoned 2 mobs (one group) a tick (`#mobLeft room`,
  `room/mob_batch`)."
- 0-8 (tools): "`tools/dev/prof/mkzrun.py` writes `s_zrun.txt`, a scripted run for `bot.py` (door, zone entry, wave, map
  change, run end) with fixed layouts; `mkzrun.py --clean` afterwards."
