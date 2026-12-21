# Round Z — what the real server says (lead's measurement, 12-12)

Source: the user's second video (`rlk/테스트1.mp4`, 185 s, F3 charts on) and a real 26.3 server here carrying a headless player
(`tools/dev/prof/`, its README has the commands). The numbers below are from this container (4 vCPU); the user's machine is
faster per core, so read them as ratios.

## 1. The video

- The user plays on a **Paper dedicated server** (F3: "Multiplayer (3rd-party Server)", brand "Paper"), client Fabric + Sodium.
- Server tick time (F3 TPS chart): quiet "9 min / 14 avg / 36 max" ms; first fight (t 20–30 s) **"9 / 39 avg / 126 max"**, the
  chart solid red, 18–24 % of ticks over 50 ms; mid-run avg 14–22 ms with single ticks of 50–115 ms every few seconds; last
  fight (160–180 s) median about 35–40 ms, 7–14 % of ticks over 50 ms; run end (180.6–181.4 s) several ticks about 3 × the 50 ms
  line. Client frames stay at 8–27 ms. So the stutter in fights is the server tick, not rendering.
- Packets to the client: idle 124 rx/s, first fight **1 104 rx/s**.
- Spikes line up with a wave spawning (21.1–21.9 s, ten ticks in a row over the line), fights with fire patches (50.8, 57.3 s),
  door passage / room change (63.7, 68.8–70.0 s) and the run end.

## 2. Reproduced here

| scenario (lobby, one player) | entities | `rlk_mob` | commands in one tick | tick avg / P50 / P95 |
|---|---|---|---|---|
| idle | 208–260 | 10–13 (all of them **sheep and chickens of the flat world**) | 1 733 | 10.7 / 10.5 / 14 ms |
| walking | | | | 13.8 / 13.4 / 17.5 |
| + 3 test mobs (`cm/test` sw ar sh), player down | 282 | | | 13.4 / 12.8 / 21.6 |
| + 8 | 355 | | | 17.7 / 17.2 / 22.7 |
| + 15 | 462 | | 3 653 | 23.3 / 22.9 / 31.1 |

About 0.85 ms per custom mob per tick with the player not even fighting back. The idle lobby alone costs a fifth of the tick.

Idle, Server-thread samples (JFR): functions 71 %, chunk ticking 15 % (natural spawning 8 %), entity tick 5.5 %, tracker 5 %.
Inside the functions: **entity NBT reads (`data get entity`, `if data entity`, `store … entity`) 28 % of the whole tick**,
`@e` selectors 11 %. With 8 mobs: functions 90 %, entity NBT 32 %, selectors 21 %.

## 3. Unit costs (µs per command; K copies in one function, P50 delta; ± 1)

| command | µs |
|---|---|
| `scoreboard players set` | 0.8 |
| `execute if score … run scoreboard …` | 2.0 |
| `function` (plain) / macro with constant arguments | 0.9 / ≈ 0 |
| `execute if entity @s[tag=…]`, `if predicate rlk:in_f`, `attribute … get`, `on passengers` | < 0.5 |
| `if items entity @s weapon.offhand …` / `container.* …` | 0.3 / 3.8 |
| `@e[tag=x]` no type, about 210 entities (grows with the entity count) | 3.8 |
| `@e[type=marker,tag=x]` | 2.0 |
| `@e[tag=x,distance=..8]`, `@a[tag=player]` | ≈ 0 |
| `tp @s ~ ~ ~` on a display | 3.5 |
| `data get entity <marker> Pos[0]` / `if data entity <interaction> interaction` | 2.3 / 0.9 |
| `data modify entity <text_display> text set value …` | 7.9 |
| `execute store result entity <item_display> transformation.scale[0] …` | 14.4 |
| `data merge entity <item_display> {…}` (same value) | 18.4 |
| `data get entity <mannequin avatar> Health` | 24.8 |
| `data get entity <husk mob> Health` | 32.7 |
| `data get entity <player> Health`, `if data entity <player> {…}` | **over 100** (first run with K = 1 000 overran the window: tick avg 63 and 119 ms; `mkbench.py` now uses K = 100) |
| `scoreboard players reset * snd` (1 315 score holders in a new world) | 68 |

## 4. What costs the tick (ranked by what the traces and the profile show)

1. **Every living thing in a loaded chunk is a pack mob.** `tick.mcfunction` lines 51–52 give `mob/setup` and then `mob/tick`
   every tick to anything that is not a player / display / marker / item …: the flat world's sheep and chickens got health bars,
   a click shield (an interaction) and 46 commands a tick each (`mob/tick` 26 + `mob/shield_ensure` 20, one 33 µs NBT read, a
   14 µs display write, a text write). 13 animals = 600 of the idle tick's 1 733 commands and about 65 of its 244 entities. On
   a normal world (the user's server) that is every cow, bat and cave monster in the loaded area, day and night.
   **Lead decision**: bound both selectors to the pack's own space (everything the pack builds is near the origin and high up:
   dungeon −64…63, lobby at 93 / 193 / 32, arenas 176…223; check the real extents) with a finite box, e.g.
   `x=-512,dx=1024,y=120,dy=400,z=-512,dz=1024` (finite on purpose: a selector box is walked section column by section column).
   A natural mob outside it is no longer a pack mob; one inside (walked or spawned into a room) is, as today.
2. **Per pack mob, per tick** (15 mobs: `mob/tick` 598 commands, `cm/tick` 465, `mob/shield_ensure` 460, rigs 400+, `cm/vis` 155):
   - `mob/shield_ensure`: three `@e[tag=rlk_mshield,distance=..24]` passes per mob (find, tp, mark) and two more written out
     for the Raiden case — mobs × shields work, quadratic in a crowd. One pass that does all three; and the tp sends a
     teleport packet per mob per tick even when the mob stands still.
   - `mob/tick`: the health bar's `store result entity … transformation.scale[0]` (14 µs, full NBT load of the display) and
     `mob/hb_num` (a macro call + an 8 µs text write) run every tick whether or not the health changed → only on change
     (keep the last width / numbers in scores on the mob).
   - `data get entity @s Health 100` (33 µs) per mob per tick to notice vanilla damage. No cheaper read exists; say what
     would be lost by reading it on fewer ticks before proposing that.
   - rig ticks (`cm/<id>/rig/tick`, `pose/*`): 2–12 entity NBT commands per mob per tick.
3. **Player NBT**: `player/health_tick` (`Health`), `player/hunger` (`foodLevel`), `player/tick` (`unless data entity @s
   active_effects[…night_vision…]`), `view/move` (`OnGround` on the avatar) — each a full player or mannequin serialise, the
   player's over 100 µs. `foodLevel` and whole-point health exist as scoreboard criteria (`food`, `health`); a permanent
   effect can be re-given on a slow clock instead of tested every tick.
4. `scoreboard players reset * snd` first thing every tick: 68 µs and it walks every score holder.
5. Idle walkers: `lobby/obj/aim_step` 189–223 commands a tick and `view/aim_step` 141 (ray steps), `items/hook/tick_player` 148,
   `player/update_item` 51, `items/stat_light` 52, `char/hotbar` 37, `player/hotbar/blank` 44.
6. 267 `@e` selectors with no type or distance bound in the idle tick, 397 with 15 mobs (3.8 µs each at 210 entities, more as
   the fight adds entities: every custom mob brings 7–14 entities).
7. Natural spawning is 8 % of the idle tick here; the pack summons its own mobs. Not changed without the user's word (it is
   their world's rule); listed for the report.

Not measured yet: a real run (rooms, doors, wave spawn tick, room change), bosses, the player attacking with effects, the
packet producers behind 1 104 rx/s.
