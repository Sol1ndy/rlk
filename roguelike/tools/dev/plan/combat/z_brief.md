# Round Z (12-12) — mid-project polish: the lead's brief

The user, 12-12: 「이번에는 중간점검 차원에서 전체적으로 다듬어 볼 거야. 우선 지금의 에이전트 기준 코드가 비효율적이라거나, 효과가 잘못
들어갔다거나 하는 부분을 찾아서 고쳐. 나는 플레이 영상을 찍고 있을 거야.」 and, with the first video (16.8 s, lobby, 아를레키노, walking
and turning the camera): 「그냥 걸어다닐 때 캐릭터가 시점을 뒤늦게 따라오면서 뚝뚝 끊기는 현상이 있어.」

This is a review-and-fix round over code that earlier sessions wrote. Nothing new is designed. Two kinds of finding count:

- **Inefficient code**: work done every tick that buys nothing (an unguarded `@e` scan, a selector without `type=` / `limit=` /
  `distance=` where one is known, an entity NBT read or write every tick where a score would do, the same value computed twice in a
  tick, a macro call whose arguments change every tick, functions that run with nothing to do, entities / displays that are never
  removed, particles or sounds sent when nobody can see or hear them).
- **Wrong effects**, in both senses:
  - *gameplay*: a stat, buff, debuff, proc, reaction, status, cooldown or duration that does not do what its item text / engraving
    text / skill text / README section says (wrong number, wrong unit — ticks vs seconds, % vs flat —, wrong target, wrong trigger,
    fires twice or never, stacks when it should not, survives death / room change / character swap, is applied to the camera
    player instead of the body, ...);
  - *presentation*: a particle, card, sound, title or model at the wrong place, time, target or size, left behind, or missing where
    the same kind of event has one.

## 0. Common rules (every lane)

- Read `roguelike/README.md` chapter 0 first: 0-3 (map), 0-4 (generators and the paths each owns), 0-6 (the user's rules — all
  binding: Korean UI text, vanilla sounds only, no tips, no elemental immunity, the telegraph rules, the real-game traps), 0-8
  (tools). Then the README section of what you own.
- **Generated output is never edited by hand.** Find the generator (0-4), fix it, regenerate. A hand-written function is edited
  directly. If you cannot tell which it is, it is generated until you have shown otherwise (`git log`, the generator's output list).
- **A performance fix must not change behaviour.** Proof: the same scenario run before and after through the simulator gives the
  same trace (damage events, positions, scores, entity lists) tick for tick, and the commands-per-tick count went down. Measure
  first, fix what is hot; do not chase savings under about 1 % of a tick. Report before / after numbers per scenario.
- **An effect fix needs evidence of intent**: the text the player reads (`items.md`, `engravings.md`, the item / skill lore in the
  generator, the README section) against what the code does. When text and code disagree: if a balance suite or table pins the
  implemented value (`tools/dev/sim/bal`, README balance tables), the text is wrong — fix the text; otherwise the code is wrong —
  fix the code. List every such case with both values. **Do not retune balance, do not add features, do not redesign.** A design
  question (it works as written but looks like a bad idea) goes into the report, not into the tree.
- Verbatim user text stays verbatim (the boss lines, the item names). No model id anywhere. No tips in boss / mob fights.
- Scoreboard `add` / `remove` never get a negative literal. Lowercase resource ids. Font cells ≤ 256 px.
- Do **not** edit `roguelike/README.md` (the lead merges the docs). Write `roguelike/tools/dev/plan/combat/<lane>_progress.md`:
  what you looked at, a findings table (id · file / generator · what is wrong · evidence · fix or "reported only" · how verified),
  before / after numbers, what only a person in the game can check, what you did not get to, and the README lines the lead should
  change. Keep evidence images (if any) under `review/z/` and small.
- Other lanes work at the same time. Stay inside the paths your lane owns (below). A needed change in someone else's path goes into
  your report under "requests". `data/rlk/function/load.mcfunction` is shared: add or change single lines only, never reorder.
  If your files are in the scope of `tools/dev/sim/hr/tests/ident_hr.py`, add your own allow group named `round Z <lane>` and
  extend the prefix tuple in `test_cam.py` D1 with `'round Z'` (several lanes will add the same tuple entry: that is fine).
- Commits end with exactly these two lines (and nothing else model-related):
  ```
  Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
  Claude-Session: https://claude.ai/code/session_019wi9c7roqDDkFi2TvFWw6G
  ```
- Usage is limited by the week (0-6): run the suites of what you changed, not everything, while iterating; one full pass at the end.
- Nobody can run the game client here. The user is the only in-game test, so say plainly what you could not verify.

## 1. Environment (a new container: the old scratchpad paths in older briefs no longer exist)

```
S=/tmp/claude-0/s/234196383300/scratchpad
```
- Your worktree: `git -C /home/user/rlk worktree add $S/cb/wt_<lane> -b wip/z-<lane> origin/wip/z`; push your branch
  (`git push -u origin wip/z-<lane>`, retry 2 / 4 / 8 / 16 s on network errors) at checkpoints — a container can be replaced, and
  only what is pushed survives.
- Resource pack (not in git): the 11-30 pack is unpacked at `$S/rp_rel6` (tree hash 28943ee2…, 4 975 files). Never write to it:
  `cp -r $S/rp_rel6 $S/rp_<lane>` and pass your copy to generators that take `--resourcepack`. Report every pack file you change
  (`diff -rq $S/rp_rel6 $S/rp_<lane>`); if none, say so.
- Real server check: `RLK_DEV=$S bash <worktree>/roguelike/tools/dev/loadcheck.sh <worktree>/roguelike <tag>` → must print
  `0 function load failure(s)`. It kills every java process and holds a lock; lanes queue. If it hangs for minutes, the server did
  not stop: kill that java process, remove `$S/mcsrv/.lock`, run again.
- Simulator suites run from a copy outside the datapack:
  ```
  SIM=$S/cb/<lane>_sim; rm -rf "$SIM"; cp -a <worktree>/roguelike/tools/dev/sim $SIM
  (cd $SIM && grep -rl --exclude='*.md' --exclude='*.json' 2f5e7b47-ba2f-58bc-b880-1598991e2f8e . | xargs sed -i "s|/tmp/claude-0/-home-user-rlk/2f5e7b47-ba2f-58bc-b880-1598991e2f8e/scratchpad|$SIM|g")
  cd $SIM/<suite dir> && python3 <suite>.py <worktree>/roguelike
  ```
  (re-copy after you change a suite in the worktree). The simulators count commands per tick (`grep -rn "commands a tick"`).
- The 26.3 client jar is at `$S/mcclient/client.jar` (unobfuscated names; some classes are unpacked under `$S/mcclient/x`), the
  server jar at `$S/mcjar/server.jar`. Read them with the JDK's own `javap` (`$S/jdk/jdk-25.0.5.1+2/bin/javap -p -c`). **No
  third-party decompiler** (downloading / running one is not allowed here).
- Regeneration, in this order, twice, with no diff after the second and the same pack hash both times
  (`(cd $RP && find . -type f -print0 | sort -z | xargs -0 sha1sum) | sha1sum`):
  ```
  cd <worktree>/roguelike
  node tools/build_scarlet_rig.mjs --resourcepack $RP && python3 tools/build_mboss_hr_fx.py --resourcepack $RP \
   && python3 tools/build_bossbar.py --resourcepack $RP && python3 tools/build_combat_fx.py --resourcepack $RP \
   && node tools/build_player_rig.mjs --datapack . --resourcepack $RP && python3 tools/build_player_audio.py \
   && python3 tools/build_blank_tex.py --resourcepack $RP && bash tools/dev/regen_all.sh . --mobs \
   && python3 tools/build_mboss_bf_fx.py --skip-rp && python3 tools/build_mboss_fg_fx.py --skip-rp
  ```
  During a regeneration the tree shows thousands of transient deletions: never commit in the middle of one. The player rig
  generator only overwrites (0-4): a file it no longer writes must be deleted by hand, compared against a generation into an empty
  datapack.
- End gates on your final tree: regeneration ×2 clean, `python3 tools/check_mboss_pack.py` 0, loadcheck 0 with `Done (`,
  `python3 -I tools/dev/rplint.py $RP` 0, `python3 -I tools/dev/atlas_px.py $RP` ≤ 13.2 M, the suites of what you touched, and for
  anything under `boss/scarlet`, `mboss/cam`, `player/`, `view/`, `char/motion`: `hr/tests` `ident_hr`, `test_cam`, `test_seq`,
  `test_vi`, `test_wi`, `test_body`, `test_flow`, and `cb/tests` `test_cb`, `chainparry`.

## 2. Lanes of the first wave (three at a time, 0-6)

### ZV — the walk: 「캐릭터가 시점을 뒤늦게 따라오면서 뚝뚝 끊기는」  (branch `wip/z-view`)
Owns: `data/rlk/function/view/**`, `data/rlk/function/char/motion/**` and its generator `tools/build_player_rig.mjs`,
`tools/player_motion/**`, `tools/build_player_beat.mjs`, `data/rlk/function/player/def/beat/**` where the rig is moved.
The video is at `$S/cb/v5/in/walk.mp4` (1920×1080, 60 fps; frames at 960×540 in `$S/cb/v5/f/0001.jpg`…).

What the lead found (verify, do not assume):
- The camera is the vanilla third-person camera of the real player, who rides the seat (`rlk_vseat`) that rides the avatar
  (mannequin `rlk_av`). The avatar is moved by writing `Motion` every tick (`view/move`); the client interpolates it.
- The visible body of 아를레키노 · 스커크 · 나비아 is a set of item displays (`rlk_pm`, `teleport_duration:1`) that
  `char/motion/loco/tick` (and `combat_tick`, the clips, `dash_face`, `beat/face`: 167 `tp` lines) **teleports to the avatar's
  position every tick**. Functions run before entities move, so the displays are sent the avatar's position of one tick ago, and the
  client moves a display and a living entity with different interpolation (26.3 has new classes: `InterpolationHandler`,
  `LinearInterpolationHandler`, `SteppedInterpolationHandler`, `PositionPath`, `InterpolationTracker` — read them, and
  `Display`, `LivingEntity`, `Mannequin`, `EntityType` (update interval, tracking), `ServerEntity`). So camera and body agree only
  at a steady speed with evenly arriving packets; on starts, stops, turns, the sprint ramp of round Y (speed changes for 7 ticks) and
  uneven packet arrival the body lags and catches up in steps.
- Also rule out or confirm: a server tick that is too slow in the lobby (count commands per tick for the lobby walk; lane ZE does
  the engine, ask in your report if the hot spot is outside your paths), the avatar's turning (`view/turn`, 45° a tick) and the
  gait's frame stepping (`loco/advance`, frames skipped at speed) as what the user calls 「뚝뚝 끊기는」.

What to deliver:
1. From the video: measure it. The avatar's place on the screen is fixed by the camera, so the body's offset from that place over
   time is the fault itself (starts, stops, turns). State what the stutter is: position, rotation, gait frames, or frame time.
2. A small model of the client's interpolation for both entity kinds (from the bytecode), fed with the server's per-tick trace of a
   walk (start, sprint with ramp, turn, stop, jump, wall), giving the body-to-camera offset per frame before and after, with and
   without packet timing noise. This is the regression test (`tools/dev/sim/cb/tests/…`), with a pass line that matches what a
   person would call smooth.
3. The fix. Candidates: (a) the displays ride the avatar (`ride … mount`; position then comes from the vehicle on the client, no
   lag and no packet noise; needs the rider offset of a mannequin taken out of every pose, `tp` replaced by `rotate`, and care
   with scale changes — round Y's veil shrinks the avatar during cutscenes —, dismount on `tp`, the stand-in rig `lite`, the beat,
   the dodge moves, cutscene actors, respawn / character swap); (b) keep `tp` but give the displays the same interpolation as the
   avatar and aim them at where the avatar will be after this tick's move. Choose by what the bytecode says is exact, not by which
   is less work; say what each costs. The mannequin characters (루미네 · 클로린드 · 로노바 · 네페르) have no display body: check
   that nothing of theirs (held weapon displays, effects that follow the body) has the same fault.
4. While you are in these paths: the per-tick cost of `view/**` and `char/motion/**` (entity NBT reads / writes per tick — `Motion`
   and `Pos` on a mannequin —, repeated `@e[tag=rlk_av,limit=1]` lookups, macro calls every tick) under the common rules.
Everything a clip, the beat, the dodge or a cutscene shows must look the same as before apart from the follow itself; the existing
suites (`test_cb`, `test_vi`, `test_wi`, `test_body`, `test_cam`, `test_seq`) must pass, changed only where they assert the old follow.

### ZE — the engine's every-tick path  (branch `wip/z-engine`)
Owns: `data/rlk/function/tick.mcfunction`, `load.mcfunction` (shared, see above), `player/**` except `player/def/beat/**`,
`combat/**`, `element/**`, `mob/**`, `minimap/**`, `ditem/**`, `shop/**`, `lobby/**`, `snd/**`, `fx/**`, `invd/**`, `codex/**`,
`run/**`, `util/**`, `bossui/**`, root functions, and their generators.
1. Profile: commands per tick and the top functions for these scenarios — lobby idle, lobby walking, a room with no fight, a room
   fight with 3 / 8 / 15 mobs, a mid-boss fight, 홍련 (the last two only for the engine's share). Report the table before fixing.
2. Fix the hot spots under the common rules (trace-identical).
3. Effects in these paths: damage contexts, element application and reactions (README 4), knockback, hit-stop, heal orbs, gold,
   damage numbers, health bars, shields, status clean-up on death / room change / run end, sounds (the `snd` overlap guard), HUD.
   Check each reaction's numbers and targets against README 4 and the element tables.

### ZI — items, engravings, level-up  (branch `wip/z-items`)
Owns: `data/rlk/function/items/**`, `engravings/**`, `lvup/**`, `ench/**`, `bal/**`, `items.md`, `engravings.md`, and their
generators (0-4).
1. For every item and every engraving: the text the player reads (lore in the generator, `items.md`, `engravings.md`) against the
   implementation — value, unit, trigger, target, duration, cooldown, stacking, clean-up (unequip, death, room change, run end,
   character swap), and whether the effect acts on the body (`rlk_body`) and reads the player's scores. Build this as a table and
   as a test (`tools/dev/sim/bal/tests/` or a new suite) that drives the real hooks in the simulator, so the next change is caught.
2. Fix under the common rules; list every text-vs-code case with both values and which side you changed and why.
3. Efficiency of the hooks (`items/hook/**`, `items/proc/**`, `equip_scan`, `stat_light`): what runs every tick for an item the
   player does not hold, inventory scans, NBT reads.

## 2b. Lane of the second wave: ZR — rooms: the door, the wave, the run end  (branch `wip/z-rooms`)

The user, about the second video: 「전투 상황과 문에 다가갈 때 문이 열리면서 버벅임이 있다」. Read `z_prof.md` first (what the real server
says) and `tools/dev/prof/README.md` (the tools; `bot.py` prints the server's own per-tick time per `mark` section — `STAT` lines).
The player's body and camera are moved by the server every tick (the avatar's Motion, `view/**`), so one long server tick is seen
as a jolt of the whole picture, not only as a late mob.

Owns: `data/rlk/function/room/**` (the door, zones, waves, objects, fall, the room tick) and `tools/flatten_zones.py`, plus
`run/**` from here on (ZE hands it over; tell me if ZE has open edits there). Not `room/cboss/**`, `room/raiden/**`,
`room/rift/**` (their generators) unless the fix needs one line there — ask first. `cm/**` spawn functions are read-only for you.

1. **The door.** `room/tick` line 11: when the body comes within 2.6 blocks of a closed door, `room/door_reveal` runs
   `room/zone_build` for the zone behind it in that same tick: `room/lz/<fn>_<theme>` — up to 412 commands, 286 `fill`s (a
   20 × 10 × 20 box of stone, then the same box of air, a ceiling layer of 361 `light[level=15]` blocks, patterns, terrain,
   props) — about ten thousand block changes and their light, then the door steps. Measured on the real server here (busy
   machine, read as a ratio): the build tick is 200–380 ms against 45–90 ms around it; in the user's video the door ticks are
   60–115 ms against 14. Make the build cost no single long tick:
   - Preferred: slice the build over consecutive ticks (measure what a slice may hold — blocks changed, not lines; the light
     layer may deserve its own slice), open the door when the last slice is done, and start earlier so the door is open at about
     the moment it opens today (the body walks about 0.2–0.3 blocks a tick, sprints faster: derive the reach from the slice
     count and the real speeds in `view/move`, and say what you chose). 2 160 build functions exist; do not multiply the file
     count by the slice count — find a form that slices in place (for example a phase score and per-line or per-block guards
     written by `flatten_zones.py`, or per-slice sub-functions only if the count stays reasonable). The functions are
     `flatten_zones.py`'s output: change the tool, run it, never edit them by hand.
   - What must not change: what the player can see before the door opens (the zone behind a closed black door stays unseen —
     check the camera of the F5 view against the 10-block walls before building anything earlier than today), the order of
     `zst`, `door_step`, `rift/roll`, the minimap, the sounds f8 / f9 at the opening, boss rooms (`cboss/build`, `raiden/build`),
     and the erase on map change (a half-built zone must be erased cleanly if the run ends or the map changes mid-build).
   - Entering a zone whose build is still running (a dash through the door frame, a teleport) must be impossible or harmless.
2. **The wave.** In the video the tick is over the line for ten ticks in a row when a wave appears (「적 출현」, 21.1–21.9 s).
   Find what the spawn tick and the ticks after it do (`room/combat_start`, `mob_wave`, `mob_loop`, `mob_summon`, `mob_init*`,
   the `cm/*/spawn` and rig set-up, the title, sounds, bars) and stagger what can be staggered without changing what the player
   sees (mobs appearing over 3–5 ticks instead of one is fine if the telegraph and the first attack times do not move).
3. **Room change and run end** (63.7 s, 180.6–181.4 s in the video): `room/gen*`, `erase_cells`, `run/fail`, `run/end`,
   `room/wipe` — the same treatment: no tick does a whole map's worth of fills.
4. Measure before and after on the real server, per case, with `bot.py` (`STAT` max and the ticks over 50 ms): a door, a wave of
   6, a map change, a run end. A run needs the node map after `run/start`: script it (read `view/map_tick`, `room/node/**`,
   how a node is picked) and add the bot lines to `tools/dev/prof/` so the next person can drive a run; if that costs more than
   an hour, call `room/zone_build` and the wave functions directly on a prepared world instead and say so.
5. Effects in these paths that are wrong against README 10 (rooms) — fix under the common rules; list what you leave.

Report: `zr_progress.md` (what was slow and why, the fix, before / after numbers, what to look at in game, what you left).

## 3. Later waves (not started yet)
Character kits (`char/**` outside `char/motion`), custom mobs and rooms (`cm/**`, `room/**`), bosses (`mboss/**`, `boss/**`), and
whatever the user's next videos show.
