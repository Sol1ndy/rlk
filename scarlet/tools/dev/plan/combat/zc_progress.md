# Round Z, lane ZC — the seven kits (`char/**` without `char/motion/**`, `char/cine/**`)

Branch `wip/z-chars`, base `wip/z-int` 7b45167c4 (merged in before the work was measured). 12-12.
Nobody ran the game client. Every statement below is marked **[sim]** (offline simulator, script and result given),
**[server]** (real 26.3 server, no player online), **[bytecode]** (read with `javap` from the 26.3 client jar) or **[read]**
(read from the code only).

## 0. What changed, in one screen

| # | what | files | kind |
|---|---|---|---|
| 1 | 아를레키노: the summary line of the burst's heal said 「생명의 계약의 4% + 공격력의 10%」; the burst does, and its own text says, 「해소한 생명의 계약의 30% + 공격력의 40%」 | `char/arlecchino/def` | text |
| 2 | 로노바 법구 (25 pieces) and 네페르 법구 (87 pieces): the pieces ride one invisible carrier; only the carrier is teleported; the spin is one `rotate` every 10 ticks that the client interpolates | `char/{ronova,nefer}/cat_{spawn,tick,tp}` + new `cat_{10,mount,rm,turn,turn_m}`, `char/ronova/{na,echo_fire,cat_flash}`, `char/player_init` | cost, same picture |
| 3 | 나비아 결정 파편 icons (`rlk_nvsh`) and 로노바 잔향 icons (`rlk_rnec`) ride the avatar | `char/navia/{sh_build,sh_tick}`, `char/ronova/{ec_build,ec_tick}`, new `char/krd/{on,held,late}` | follow without the one-tick lag; cost about even (section 3) |
| 4 | 네페르 풀 이슬 rows: nothing is looked up while there is no dew, one avatar lookup otherwise | `char/nefer/dw_tick`, new `dw_tp` | cost, same state |
| 5 | 아를레키노 핏값 marks: the upkeep (5 entity scans a tick) sleeps while no mark and no marked mob is left | `char/arlecchino/{tick,mk_spawn}`, new `mk_live` | cost, same state |
| 6 | typed selectors on per-tick lines | `char/navia/tick`, `char/lumine/tick` | cost, same state |
| 7 | stale header comments (밤 꿰뚫기 heal 100 % / 110 % → 2 % / 3 %; 사형 선고 잠식 +15 % → +8 %) | `char/clorinde/lunge`, `char/ronova/doom` | comment |
| 8 | tools: `tools/dev/sim/zc/zc.py` (profile / trace / icon arithmetic), `zcbench.py` + `zcbench.sh` (server bench); `ident_hr.py` allow group `round Z ZC (12-12): …` | `tools/dev/sim/zc/**`, `tools/dev/sim/hr/tests/ident_hr.py` | tools |

No behaviour of a skill, burst or passive was changed. No generated file was touched (the kit files outside `char/motion`,
`char/cine` have no generator). No resource pack file changed.

## 1. Texts against the code

Method: for each character the in-game texts of `char/<id>/def` (skill, burst, passive, weapon, the 「한눈에 보기」 summary) were
extracted and every number, unit, trigger, target, duration, cooldown, cap and element was looked up in the code and in the
constants of `load` **[read]**. Rule used: a number pinned by a suite, a balance table or the README makes the text wrong;
otherwise a specific text makes the code wrong.

| character | told | does | side changed | why |
|---|---|---|---|---|
| 루미네 | every number of the texts | the same | — | checked: cooldowns, coefficients, 혹한의 별, passive |
| 스커크 | every number of the texts | the same | — | one note below (energy on a perfect dodge) |
| 클로린드 | every number of the texts | the same | — | header comment of `lunge` was stale (fixed, comment only) |
| 아를레키노 | summary block: 「회복: 생명의 계약의 4% + 공격력의 10%」 | `burst`: 해소한 생명의 계약 × `#arHealBol` 30 % + 공격력 × `#arHealAtk` 40 %; the burst's own text in the same file says 30 % / 40 % | **text** (the summary line) | two texts of one file disagreed; the constants are named in `load` and the full burst text matches them, so the summary was the stale one |
| 나비아 | every number of the texts | the same | — | |
| 로노바 | every number of the texts (잠식 +8 %, 첫 검기 잠식 +10 %, …) | the same | — | header comment of `doom` said +15 % (fixed, comment only); README and a `load` comment are stale (section 7) |
| 네페르 | every number of the texts (충전 12초, 그림자 13 / 13 / 18 %) | the same (`#nfCd` 240) | — | README is stale (section 7) |

Reported, not changed (design or not this lane's file):

- 스커크: the weapon text promises 「원소 에너지 10pt」 on a perfect dodge, but 스커크's energy slot is 뱀의 계략 and
  `player/def/pd_go` skips the gain while 일곱빛 섬광 runs (`#skMode` 1). `player/**` is not this lane's; whether the line
  should name 뱀의 계략 for her is a text decision. **[read]**
- 아를레키노's skill text 「대충 그쪽을 보고 쓰면 알아서 적을 찾아간다」 describes behaviour, it is not advice; left.
- The 「한눈에 보기」 blocks are the existing character guides; left as they are.

## 2. Other faults

| where | fault | state |
|---|---|---|
| `char/arlecchino/mk_clean` (from `tick`) | 4 unbounded entity scans + 1 in `tick` every tick, for marks that exist for a few seconds after a skill | fixed (#5) |
| `char/nefer/dw_tick` | 3 avatar lookups + 3 untyped scans every tick with no dew row in the world | fixed (#4) |
| `char/{ronova,nefer}/cat_tp` | 25 / 87 `tp` and 25 / 87 packets every tick, standing or not (the float bobs, the pieces spin) | fixed (#2) |
| `char/navia/sh_tick`, `char/ronova/ec_tick` | 3 avatar lookups + 3 untyped scans + up to 6 / 3 `tp` every tick; the icons trail a walking body by one tick | changed (#3), see the trade-off in section 3 |
| `char/arlecchino/mk_spawn2`, `mk_grow` | one 핏값 mark = 54 block displays per marked mob; the tick after: 27 scan lines and 54 `data merge` per mob | reported only (an event, a few times a fight; a cheaper mark is a new model = design) |
| `char/navia/fire_dir` | reads the avatar's `Rotation` NBT twice per shot (an event; each read is dearer now that displays ride the avatar) | reported only |
| `char/lumine/star_tick` | 혹한의 별 follows by a `tp` every tick; it orbits with a motion of its own | left (one display, its own path) |
| `char/hotbar` | 39-44 commands every tick for every character: 2 `if items` on the hotbar slots + about 30 scoreboard lines; it polls because a dropped item must be re-made | reported only (about 40 µs; a gate would need a change signal that the game does not give) |
| `mboss/cam/veil` (not this lane's) | the kit displays (`rlk_nvsh`, `rlk_rnec`, `rlk_rncat`, `rlk_nfdw`, `rlk_nfcat`, `rlk_lstar`) are not in its list: during a boss camera hold they may stand visible beside the hidden avatar | request to the lead (section 6); not verified whether `char/tick` runs during a hold |
| `tools/dev/sim/cb/tests/test_follow.py` line 731 (integration head 7b45167c4 and 9b5994009) | a syntax error: `lane ZV's line … the avatar's place` inside a single-quoted f-string; the suite does not start | reported; run here with those two apostrophes escaped in the copy only (section 5) |

## 3. Per-tick cost of the kits

Script (`tools/dev/sim/zc/zc.py prof <roguelike>`, simulator `tools/dev/sim/ze`), one run per character: lobby idle 80 ticks,
lobby walk 120 ticks, then a run: first door, second zone, 4 lasting mobs, 60 ticks without input and a 520-tick fight (a click
every 7 ticks, both skills twice, the burst twice with the energy filled). Numbers are **commands a tick** of the kit functions
(self; the simulator counts `execute … run <command>` as two and one `execute as <n entities> run …` as n) and the cost counters
of those functions. **[sim]**

Ranking before (tree 7b45167c4; 루미네 / 스커크 / 클로린드 measured on c5de793ea, their kit files are the same):

| character | lobby idle: tick / kit | fight: tick / kit | top kit functions, idle (self) | dear operations a tick |
|---|---|---|---|---|
| 루미네 | 1045 / 72.0 | 2253 / 94.6 | hotbar 39, char/tick 24, lumine/tick 9 | scans 2 |
| 스커크 | 1231 / 75.0 | 2417 / 91.2 | hotbar 39, char/tick 23, skirk/tick 13 | scans 2 |
| 클로린드 | 1047 / 74.0 | 2435 / 131.1 | hotbar 39, char/tick 23, clorinde/tick 12 (fight: scan 15, nv_tick 11) | scans 1 (fight 3.5) |
| 아를레키노 | 1243 / 80.0 | 2599 / 103.8 | hotbar 39, char/tick 24, arlecchino/tick 11, mk_clean 6 | scans 6 (fight 7.1) |
| 나비아 | 1271 / 110.0 | 2641 / 130.4 | hotbar 44, navia/tick 27, char/tick 24, sh_tick 15 | scans 10 (fight 10.8) |
| 로노바 | 1092 / 118.6 | 2313 / 137.8 | hotbar 39, char/tick 24, cat_tick 21, ronova/tick 19, ec_tick 14 | scans 12.1, **tp 25, packets 25**, 1 macro |
| 네페르 | 1103 / 129.5 | 2573 / 194.6 | hotbar 44, nefer/tick 33, char/tick 24, cat_tick 17.5, dw_tick 9 | scans 12, **tp 87, packets 87**, 1 macro |

After (same script, tree of this branch):

| character | kit commands a tick, idle → | fight → | scans a tick, idle → / fight → | tp + rotate a tick → | packets a tick (idle) → |
|---|---|---|---|---|---|
| 루미네 / 스커크 / 클로린드 | unchanged | unchanged | unchanged | unchanged | unchanged |
| 아를레키노 | 80.0 → 73.0 | 103.8 → 97.2 | 6.0 → 1.0 / 7.1 → 2.3 | — | — |
| 나비아 | 110.0 → 101.0 | 130.4 → 134.3 | 10.0 → 4.0 / 10.8 → 7.5 | 2.69 → 2.73 (fight) | 4.1 → 4.7 (fight) |
| 로노바 | 118.6 → 119.5 | 137.8 → 138.7 | 12.1 → 6.3 / 14.4 → 8.6 | 25.0 → 3.5 | 25.1 → 3.6 |
| 네페르 | 129.5 → 134.6 | 194.6 → 199.7 | 12.0 → 6.2 / 12.7 → 6.9 | 87.0 → 9.7 | 87.0 → 9.7 |

The command count hardly moves (네페르 even +5: one `rotate` per piece every 10th tick is counted as 87 commands, the old
`tp @e[87 pieces]` as one). What moved is what a command costs. Measured on the real 26.3 server with
`tools/dev/sim/zc/zcbench.sh` (its own server directory `$RLK_DEV/zcbsrv`, about 830 entities, no player online, median tick
time; the container was loaded by other lanes, the figures move by some µs from run to run) **[server]**:

| a tick | µs |
|---|---|
| `tp` 87 free block displays (one command, the old 네페르 follow) | 210 |
| `tp` 25 free block displays (the old 로노바 follow) | 95 |
| `tp` the carrier with 87 block displays riding it | 75 |
| `tp` the carrier with 25 riding | 24 |
| `rotate` 87 riding block displays (one line; runs every 10th tick) | 22.5 |
| the old icon follow: one `tp @e[tag=…]` line of two displays (three such lines a tick) | 20.5 each |
| `rotate` 6 riding block displays (one line, the new icon follow) | 14.8 |
| `data get entity <mannequin> Rotation[0]`: no riders / 11 item displays riding / 11 + 6 block displays riding | 2.4 / 42.9 / 59.4 |
| `execute store result entity <mannequin> Motion[0]`: 11 riding / 11 + 6 riding | 60.8 / 84.4 |

So, server time of the kit lines a tick (estimate from the table) and packets to the client:

| | before | after | packets a tick before → after |
|---|---|---|---|
| 네페르 법구 | about 210 µs | about 77 µs (75 + 22.5 / 10) | 87 → 1, plus 87 once every 10 ticks |
| 로노바 법구 | about 95 µs | about 25 µs | 25 → 1, plus 25 once every 10 ticks |
| 네페르 풀 이슬, no dew | 6 lookups, about 20 µs | 0 | — |
| 아를레키노 marks, none in the world | 5 scans, about 15-20 µs | 0 | — |
| 나비아 icons, 6 displays (the most) | about 60 µs | standing about 60 µs, walking about 120 µs | walking 6 → 0 (the yaw only when the camera turns) |
| 로노바 icons, 3 displays (the most) | about 60 µs | standing about 40 µs, walking about 70 µs | walking 3 → 0 |

**The icons riding the avatar are not a saving of server time**, and I say so plainly: a display riding the avatar is written
into the avatar's NBT, so every NBT access of the avatar costs about 2.8 µs (read) / 3.9 µs (write) more per riding display
(measured above: + 16.5 µs a read, + 23.6 µs a write for 6 block displays). On this tree the avatar is read twice on a standing
tick (`view/av_tick` Health, `char/motion/loco/observe` OnGround) and read 3 times + written twice on a walking tick
(`view/turn` Rotation, `view/move` Motion ×2) **[sim: the simulator's NBT counters per function, script not committed; then read]**. What riding buys
is the picture: the icon no longer trails a walking body by one tick (the same fault lane ZV removed from the rig), and no
position packets. Decision left to the lead in section 6, with the alternative.

### How "same behaviour" was shown

`python3 zc.py trace <tree before> <tree after>` runs the script above on both trees and compares the whole game state after
every tick (entities with tags / place / rotation / motion / NBT / team / vehicle / attributes / effects, the player's
inventory, every score, every storage, the output lines, the schedule, the blocks). **[sim]** Result, tree 7b45167c4 against this
branch:

```
ok   루미네: 934 ticks equal        ok   스커크: 964 ticks equal       ok   클로린드: 964 ticks equal
ok   아를레키노: 964 ticks equal    ok   나비아: 964 ticks equal       ok   로노바: 964 ticks equal      ok   네페르: 964 ticks equal
```

Five intended differences are taken out of the comparison; each is compared in another way instead (the list is the comment
block above `CARRIER` in `zc.py`):

1. **Riding icons** (`rlk_nvsh`, `rlk_rnec`): compared is the place they are **drawn** at relative to the avatar = entity place
   + yaw-turned translation, and their yaw. Before: entity place = where the avatar stood when the follow function ran, plus
   `^0.45 ^h ^-0.05` (로노바 `^0.75`). After: entity place = the avatar's rider point (feet + 1.8), translation = old translation
   + (0.45, h − 1.8, −0.05). Equal on every tick of the script, to 0.001 block. The 39 summon lines are also checked one by one:
   `python3 zc.py icons <before> <after>` → `ICONS OK (39 lines …)`. The identity used — a display's local +x is the execute
   `^left`, +z the `^forward` of its yaw — holds for a display without `billboard` (renderer: rotation about Y by −yaw, then
   the transformation).
2. **Catalysts**: compared is the place of every piece (after: the carrier's place; a display riding a display sits at the
   carrier's own place, both have height 0). Not compared: the pieces' yaw, `teleport_duration` (2 → 10), the carrier entity,
   storage `cat.yaw`.
3. Scratch scores of the new helpers (`#krdSc`, `#krdOn`, `#catRd`, `#catY`, `#arMkOff`, and `#t1` / `#t2 tmp`, which
   `nefer/cat_tick` leaves with other values and nothing reads before writing), the 1-tick schedule of `char/krd/late`.
4. The one changed text (#1).
5. The rotation recorded with a `particle` line that has no `^` coordinate (로노바's red glow is placed at the carrier, yaw 0,
   instead of at the turning centre piece; the place is compared).

What the script covered and what it did not (the coverage lines are in section 5): 나비아 held shards while walking at the
mobs, both catalysts were in the world from their spawn on, 아를레키노 marked mobs. The plain fight gave 로노바 no 잔향 and 네페르
no 풀 이슬, so a second run with `--force` sets those stacks by hand, the same on both trees: equal again, with the 잔향 icons
riding through the lobby walk and the fight and the dew rows in the world. One simulator habit is filtered there: it notes
an attribute as soon as it is read, and `char/krd/late` reads the avatar's `scale`. **Not covered by any run, argued from the
code only [read]**: a crouch dodge and a boss camera hold while icons ride (`char/krd/late` → `held`: dismount, `tp` to
feet + 1.8, the same place as before), the first-person toggle, a lost carrier (`cat_10` re-creates and re-mounts within 10
ticks).

What the comparison cannot show is how the client draws the turn of the catalyst — section 4.

## 4. The floating displays: decision per display

| display | decision | why |
|---|---|---|
| `rlk_nvsh` 나비아 결정 파편 (≤ 6 block displays) | **rides the avatar** | no `billboard`, so the offset can live in the translation and the drawn place is the same by arithmetic; the icon stops trailing the walking body. Costs server time when walking (section 3) — the lead may prefer the carrier form (section 6) |
| `rlk_rnec` 로노바 잔향 (≤ 3 block displays) | **rides the avatar** | the same |
| `rlk_nfdw` 네페르 풀 이슬 (≤ 6 text displays) | **left on `tp`** (made cheaper, #4) | `billboard:"center"`: a billboarded display's translation is applied in the camera's frame (pitch included), so the world-space column beside the avatar cannot be reproduced by a translation; riding would change the picture |
| `rlk_rncat` 로노바 법구 (25 block displays) | **rides one carrier** (`rlk_rncat_r`, an empty `item_display`), the carrier is teleported | it floats to the right front of the avatar, bobs and spins by entity yaw: riding the avatar cannot keep the offset and the spin both, and 25 more passengers would be written with every avatar NBT access. On a carrier the float is the same eased move as before (carrier `teleport_duration` 2, as the pieces had), one `tp` instead of 25 |
| `rlk_nfcat` 네페르 법구 (87 block displays) | **rides one carrier** (`rlk_nfcat_r`) | the same, 87 → 1 |
| `rlk_lstar` 루미네 혹한의 별 | left | one display on its own orbit |

How the pieces turn now: `cat_turn` runs when the game time is a multiple of 10 (and on the spawn tick) and sets every piece's
yaw to the angle the old formula gives **10 ticks later** (로노바 ((t + 10) × 3) % 360, 네페르 × 2). The pieces carry
`teleport_duration:10`. **[bytecode]** 26.3 client: `ClientLevel.tickPassenger` → `Entity.rideTick` → the entity's tick →
`getInterpolation().interpolate()`; the handler steps the yaw by `Mth.rotLerp(1 / remaining steps, …)` with the display's
`teleport_duration` as the step count, then `positionRider` puts the passenger back on its vehicle. So a riding display turns
evenly to the new yaw over 10 ticks and reaches the old formula's angle when the next target arrives: 3 degrees a tick
(네페르 2), as before. The server sends a passenger a rotation packet only, and only when the packed yaw or pitch
changed (`ServerEntity.sendChanges`: the `isPassenger` branch builds `ClientboundMoveEntityPacket.Rot`) **[bytecode]**.

Intended differences a player could in principle see:

- For up to 10 ticks after a catalyst appears (entering the shoulder view, a character change) the spin speed differs: the
  pieces are created at yaw 0 and turn to the first target in 10 ticks, then at most 9 ticks pass before the first regular
  target. Before, the same start took 2 ticks.
- The phase of the spin against the game time is the old formula's, within about 2 ticks; nothing reads it.
- The pieces' server-side yaw is now a step function (changes every 10th tick). Nothing reads a piece's yaw: `ronova/na`,
  `echo_fire`, `cat_flash` and the glow line take the **place** (now from the carrier, the same place).

Rules kept: no rig display is teleported (the helpers touch only `rlk_krd`, `rlk_rncat_r`, `rlk_nfcat_r`, `rlk_nfdw`);
`char/motion/ride/held` is not involved (it handles `rlk_prd` only; `char/krd/held` is this lane's own copy of the recipe for
`rlk_krd`); no file under `char/motion/**` or `char/cine/**` was edited. `char/motion/beat/wglow_on|off` still find the pieces
by `rlk_rncat` / `rlk_nfcat` (the carrier does not carry those tags), `char/cine/hide` still finds them as block displays.
**No line is needed in another lane's file.**

## 5. Gates

| gate | result |
|---|---|
| `zc.py trace` 7b45167c4 → this branch, 7 characters | EQUAL for all 7 (section 3) **[sim]** |
| `zc.py icons` | `ICONS OK (39 lines)` |
| `cb/tests/test_cb` | 418 / 418 |
| `cb/tests/chainparry` | 117 patterns, parryable hits 624 / 624 perfect, exceptions 0 |
| `cb/tests/test_follow` | 31 / 31 — **with the syntax error of line 731 escaped in the copy** (section 2); the file in the tree was not touched |
| `hr/tests/ident_hr` | ALL IDENT_HR CHECKS PASSED (new allow group `round Z ZC (12-12): …`; `test_cam.py` D1 already had `'round Z'`) |
| `hr/tests/test_cam` | ALL TEST_CAM CHECKS PASSED |
| `hr/tests/test_seq` | ALL TEST_SEQ CHECKS PASSED |
| `hr/tests/test_vi` | 208 / 208 |
| `hr/tests/test_wi` | 220 / 220 |
| `hr/tests/test_body` | 329 / 329 |
| `hr/tests/test_flow` | 40 / 40 |
| `bal/tests/test_bal` | 117 / 117 |
| `it/tests/test_items` | not run: nothing it reads was touched |
| loadcheck (`loadcheck.sh … zc1`, real 26.3 server) | `0 function load failure(s)`, `Done (2.226s)` in the log |
| regeneration ×2 | both runs exit 0, `git status` empty after each, pack hash `28943ee2289998ae44cdd71a67080e570e98ed2c` both times (= the 11-30 pack). Run on a `git archive` export of commit fec4985ea in its own directory (section 9) |
| `tools/check_mboss_pack.py` | 0 problem(s) (4 mid-boss, 4 chapter boss, 3 special boss modules, 7 arenas) |
| `tools/dev/rplint.py` | 0 problem(s) |
| `tools/dev/atlas_px.py` | 13 109 184 px (13.109 M ≤ 13.2 M) |
| resource pack | no file changed (`diff -rq $S/rp_rel6 $S/rp_chars`: 0 lines) |

Coverage lines of the final trace runs (entity-ticks with each kit display in the world, tree after):

```
plain script:
  아를레키노  rlk_armk 1728 (riding its mob 1728)
  나비아      rlk_nvsh 1366, riding 1366
  로노바      rlk_rncat_c 924, riding 924          (no 잔향 gained in this fight)
  네페르      rlk_nfcat_c 924, riding 924          (no 풀 이슬 gained in this fight)
with --force (잔향 / 풀 이슬 set by hand before the lobby walk and at tick 40 of the fight, the same on both trees):
  로노바      964 ticks equal; rlk_rncat_c 924, riding 924; rlk_rnec 391, riding 391
  네페르      964 ticks equal; rlk_nfcat_c 924, riding 924; rlk_nfdw 624
  나비아      964 ticks equal; rlk_nvsh 1366, riding 1366
```

## 6. Decisions left to the lead, requests

1. **Icons riding the avatar (나비아, 로노바) — keep or take the carrier form?** Riding removes the one-tick trail behind a
   walking body and the position packets, and costs server time while walking (나비아 with 6 pieces about + 60 µs a walking
   tick, 0.1 % of a tick; standing about even; 로노바 about even). The alternative that is cheaper than both and draws exactly
   what was drawn before round Z (trail included): the icons ride one carrier of their own that is teleported to the avatar
   every tick (as the catalysts do) — about 25 µs a tick, no avatar NBT cost. It is a small edit of `char/krd/*` and the two
   `*_build` / `*_tick` pairs; say so and it is done. A third way keeps the riding and pays its price back: lane ZV's request
   ZV-08 (read the avatar's yaw / write its motion without NBT) is the same debt.
2. **`mboss/cam/veil`**: add the kit displays (`rlk_nvsh`, `rlk_rnec`, `rlk_rncat`, `rlk_nfcat`, `rlk_nfdw`, `rlk_lstar`) to
   the list it takes out of view in a hold, if they are seen beside the hidden avatar (to be checked in game; not this lane's
   file).
3. **스커크's weapon text** (「원소 에너지 10pt」 on a perfect dodge, section 1): text decision.
4. **`tools/dev/sim/cb/tests/test_follow.py` line 731** on the integration branch: escape the two apostrophes
   (`ZV\'s`, `avatar\'s`) or use double quotes; the suite does not parse as it stands.
5. `char/hotbar` (the top kit function for every character, about 40 µs a tick) and the 54-display 핏값 mark are reported, not
   changed (section 2).

## 7. README lines (not edited here: `README.md` is the lead's)

- §11 로노바, line 1773: 「220% + 잠식 15%」 → 「220% + 잠식 8%」 (`char/ronova/doom` `#rnErAdd` 8; the in-game text says +8 %).
- §11 로노바, line 1776: 「130% + 잠식 20%」 → 「130% + 잠식 10%」 (the in-game text: 첫 검기 잠식 +10 %).
- `load.mcfunction` line 712 (comment; not this lane's file): 명계의 반동 「잠식 +20%」 → 「+10%」 (`char/ronova/rev_wave` `#rnErAdd` 10).
- §11 네페르, line 1780: 「충전 2회, 9초마다 1회」 → 「12초마다 1회」 (`#nfCd` 240; the in-game text says 12초).
- §11 네페르, line 1781: 「EM × 29/29/38%」 → 「EM × 13/13/18%」 (code and in-game text).
- §11, new sentence for the floating displays: 「로노바 · 네페르의 법구 조각은 운반체(`rlk_rncat_r` / `rlk_nfcat_r`, 빈 item_display) 하나에
  타고, 매 틱 옮기는 것은 운반체뿐이다(`cat_tp`). 도는 것은 10틱마다 `cat_turn` 의 `rotate`(조각 `teleport_duration` 10 을 클라이언트가
  보간). 나비아의 결정 파편 · 로노바의 잔향 아이콘(`rlk_krd`)은 아바타에 탄다(`char/krd/on|held|late`; 자리는 translation 에). 조각을
  `tp` 하면 내려진다 — 옮기려면 운반체를 옮긴다.」
- 0-8 (tools): `tools/dev/sim/zc/zc.py prof|trace|icons` (the kits in the offline simulator) and `zcbench.sh` (real-server
  unit costs of the display follow; its own server directory `$RLK_DEV/zcbsrv`, queues on the loadcheck lock).

## 8. What only a person in the game can check

1. 나비아 with 1-6 결정 파편, 로노바 with 1-3 잔향, shoulder view: the icons stand where they stood (left of the avatar's head
   as the camera sees it), turn with the camera, and no longer trail the body when walking or sprinting. Then: a crouch dodge
   (the icons must not drop with the crouching body), a boss intro / camera hold, a room change, first person and back.
2. 로노바 and 네페르 법구: floats at the same place (right front, above), bobs as before, spins evenly at the old speed with no
   visible step every half second; the first half second after it appears may look different (section 4). 로노바's normal
   attack and 잔향 shots still start from the 법구, the red glow and the flash sit on it. The weapon glow of a beat
   (`wglow_on`) still lights it; a cinematic still hides it.
3. 네페르 풀 이슬 rows 1-3: unchanged place, appear and vanish with the count.
4. 아를레키노: 핏값 marks appear on hit mobs, vanish when the debt is collected or runs out or the mob dies; nothing is left
   behind after a fight. The summary line of the character sheet reads 30 % / 40 %.
5. With the F3 profiler or a packet counter, 네페르 / 로노바 standing still: the entity move packets of the 법구 drop from
   87 / 25 a tick to about 10 / 3.5.

## 9. Deviations from the brief

- `tools/dev/sim/cb/tests/test_follow.py` was run from a copy with one line repaired (a syntax error that is on the
  integration branch); the tree's file is unchanged.
- The regeneration gate (×2), `check_mboss_pack`, `rplint` and `atlas_px` were run on a `git archive` export of commit
  fec4985ea in a scratch directory with its own throw-away git index, not in the worktree: the suites were reading the
  worktree at that time and a regeneration deletes thousands of files while it runs. The worktree has no untracked or ignored
  file, so the export is the same bytes. What was committed after fec4985ea is this file and `tools/dev/sim/zc/zc.py`
  (`--force`, the coverage line), no generator input.
- `check_macro.py` (not a gate) counts two more "called without args" for the new `cat_turn_m` calls; it does not know
  `function … with storage` and reports the old `cat_tp` call the same way.
- The real server was used twice: the loadcheck, and `zcbench.sh` once (about 3 minutes, own directory, the shared lock; the
  java process it started was stopped by its own `stop`). No other program was stopped.
- The simulator of `tools/dev/sim/ze` reports two errors in 나비아's fight on both trees (`rlk:fx/nv/go`, `rlk:fx/nv/fade`:
  a TypeError inside the simulator, not a pack fault); they do not differ between the trees.
