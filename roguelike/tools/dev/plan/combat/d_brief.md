# Round D (12-13) — the death sequence: the lead's brief

The user, 12-13: 「죽는 모션도 만들어야곘어. 죽으면 모션이 있는 캐릭터들은 무릎을 꿇으며 고개를 툭 떨구는 모션을 공통적으로 넣고, 화면이 점점
어두워지면서 실제로 플레이어를 죽이는 대신 검은색 공간으로 이동해서 '사망했습니다!'라는 글씨를 위에 띄우고 쓰러져있는 아바타를 중간에 띄우면
좋겠어. 밑에는 '각성', '돌아가기' 버튼을 만들어. 각성은 사파이어를 이용한 시스템으로 만들건데 아직은 기능 만들지 말고, 돌아가기 만들면 페이드인
아웃으로 시점이 로비로 전환되도록 해.」

Today (`player/die`): `char/motion/cleanup`, 로노바's revive, then `kill @s` → the vanilla death screen → respawn → `player/on_respawn`
→ `player/hook_respawn` (boss test → `…/test/defeat`; run → `run/fail` → `lobby/go`). After this round the player is not killed.

## 0. Common rules, environment

Sections 0 and 1 of `z_brief.md` (this folder) apply word for word, with these replacements:

- Base branch `origin/wip/d`; your worktree `git -C /home/user/rlk worktree add $S/cb/wt_<lane> -b wip/d-<lane> origin/wip/d`
  (`<lane>` = `motion` / `seq`). Push at checkpoints; no pull request.
- The current resource pack is `$S/rp_rel7` (the 12-12 release; tree hash 5cddb65a…, 4 975 files). Never write to it: work on
  `cp -a $S/rp_rel7 $S/rp_d<lane>`. Report every pack file you add or change.
- This round **does** add a feature, so "do not add features" of round Z does not apply — but only what section 1 lists. No retune
  of anything else. Allow-list groups in `ident_hr.py` are named `round D <lane>`; `test_cam.py` D1's prefix tuple gets `'round D'`.
- The regeneration order (twice, tree clean and the same pack hash both times) is in README 0-4 / `tools/dev/regen_all.sh`; the
  full chain the lead runs is `z_brief.md` 1 plus `python3 tools/build_minimap.py --resourcepack $RP` — add your new generator
  (if any) to it and say where.
- Round Z rule that still bites here: a display that rides the avatar is never `tp`'d (it dismounts); turn it with
  `execute as <display> run rotate @s ~ 0`. Writing a display's NBT restarts its interpolation.
- Progress file `tools/dev/plan/combat/d<m|s>_progress.md` with: what you built, the timeline in ticks, how each claim was verified
  (simulator / real server / bytecode / read only), what only a person in the game can check, the README lines for the lead.

## 1. What the player gets (the lead's decisions; the timeline numbers are defaults — tune them, keep them as constants in `load`)

`T` = ticks after the tick the player's health reaches 0 (after 로노바's 불사의 저주 has declined to revive).

| T | what |
|---|---|
| 0 | The player is "dead" for the pack (`dead` 1: every existing guard on it keeps working) but **not killed**. Input does nothing, nothing can hurt or move the body, running skill / burst / dodge / beat states are ended cleanly. The avatar starts the death motion (2). A low vanilla sound. |
| 0–24 | Kneel: both knees to the ground by about 14, then the head drops (a quick drop, 「툭」) by about 22, a small settle. From then on the end pose is held. |
| 20–50 | The screen darkens to full black (3). |
| 52 | Under black: the player is in the death room (4), the fallen avatar is in the middle of it. |
| 58–70 | The black lifts: the room is seen. |
| 80– | The two buttons react (no click from the fight can press one). |

- The death room shows, top to bottom: the text **사망했습니다!** (large, red), the avatar in the end pose of its motion (kneeling, head
  down) facing the camera, and two buttons side by side: **각성** (left) and **돌아가기** (right). Aim with the crosshair, the aimed
  button grows / brightens, left click presses — the same interaction as the item selection space (`lvup/`, README 12), reusing
  its ray / hover code where that is cheaper than new code.
- **각성**: no function yet. It is drawn as a normal button; pressing it plays the deny sound and shows one short line
  (`아직 준비 중입니다`) — nothing else changes. Keep the place where the future sapphire revive will hook in obvious (one function,
  `player/death/awaken`), and keep the run untouched while the player sits in the room (see below) so that a later revive can
  put the player back into the same fight.
- **돌아가기**: the screen goes black (about 10 ticks), under black the old consequence of dying happens, then the lobby fades in
  (about 15 ticks). "The old consequence" = exactly what `player/hook_respawn` does today, in the same order of precedence: a 나루카미
  test → `boss/raiden/test/defeat`, a boss test → `mboss/test/defeat`, a run → `run/fail` (room cleared, character reset,
  `lobby/go`), none of these → `lobby/go`. The big 「런 실패」 title of `run/fail` would fight with the fade for the title slot: drop
  the title for this path (the chat line stays) — the death room has already said it.
- **The run is not touched before 돌아가기**: no `run/end`, no room clear, no mob removal at T 0–52. What the mobs / the boss do
  while nobody is there is not seen; they must not be able to hurt, move or kill anything of the player, and nothing may break or
  spam (boss camera holds, cutscene locks, arena borders, `room/tick`'s zone entry and door logic, the fall zone, heal orbs,
  item procs, the mob rigs' "no body" path). Audit what reads `rlk_body` / `dead` on the tick path and say what you guarded.
- A real vanilla death can still happen (`/kill`, the void): that path (`health_tick` → `on_respawn` → `hook_respawn`) must keep
  working as today. `health_tick` must not mistake the new state for it (`dead` 1 with full vanilla health).
- Edge cases to decide and write down: death during a boss camera hold or a locked cutscene (`mboss/cam`, `char/cine`), during
  the item selection space / the map screen (cannot happen? show it), during 로노바's own revive, in developer mode (no avatar:
  the body is the player — skip the motion, the rest the same), a second death signal while the sequence runs (ignored),
  `/reload` or a relog in the middle (the sequence either resumes or resolves to 돌아가기's result; the player is never left in a
  black room without buttons), `rlk:reset` / `rlk:fix` / `run/stop` during it.
- Sounds: vanilla only, quiet; nothing that reads as a tip. UI text is Korean.

## 2. The contract between the two lanes

Two hand-written functions, already in the base tree as comment-only stubs:

- `rlk:player/death/pose_on` — `@s` = the player, `at` the body. **Lane DM fills it.** Starts the death motion on whatever the
  avatar is (rig character, mannequin character, developer mode = nothing) and holds the end pose until `pose_off`. It keeps
  holding when lane DS teleports / turns the avatar entity (`rlk_av`) into the death room. Calling it twice is harmless.
- `rlk:player/death/pose_off` — `@s` = the player. **Lane DM fills it.** The avatar is as it was before (hidden mannequin shown
  again, stand-in rig gone, clip state cleared, loco running). Harmless when no pose is on.

Lane DS calls only these two; lane DM writes nothing else under `player/death/`. Constants DM publishes for DS: the tick the
knees land and the tick the head has dropped (scores set in `load`, named in the progress file); DS's fade start follows them.

## 3. Lane DM — the motion (`wip/d-motion`)

Owns: `tools/build_player_rig.mjs`, `tools/build_player_beat.mjs`, `tools/build_player_locomotion.mjs`, `tools/build_player_cine.mjs`,
`tools/player_motion/**`, the generated `data/rlk/function/char/motion/**`, `player/death/pose_on|pose_off`, the pack files those
generators write, `tools/dev/sim/cb/tests/**` for its own test.

- One death clip in the beat pipeline (`tools/player_motion/beat/clips.json`: one body track for all seven characters): the three
  rig characters (아를레키노 · 스커크 · 나비아) play it on their rig; the four mannequin characters play it on the stand-in rig
  (`char/motion/lite/**`) with the mannequin hidden — the user asked for the motion on "characters that have motion"; the stand-in
  rig gives the other four the same picture at no design cost, so do it unless it turns out to need new part models (then:
  report, and give the mannequin a lying pose instead — check with `javap` which `pose` values a mannequin accepts).
- The motion: from the standing pose the knees buckle, both knees land (a small drop of the hips, the torso sways forward and is
  caught), the arms hang, the weapon hand sinks so the weapon rests on the ground or hangs (no weapon through the floor, no part
  below the floor on any tick — the generator's existing check), then the head drops forward in 3–4 ticks with a small rebound.
  It must read as a person giving out, not as a bow. End pose stable (no idle breathing), no weapon glow, no tint, no fx cards.
- Starts from whatever was playing (attack, dodge, run): a short blend or a cut, your call — no pop of the root position.
- While the pose is on: loco / idle / hit reactions / beat clips do not take the rig back; the rig keeps riding the avatar
  (round Z), follows a `tp` of the avatar within the same tick or the next, and faces the avatar's yaw.
- A soft vanilla sound on the knee landing is yours (the UI / sequence sounds are DS's).
- Test: extend `cb/tests` (or a new `test_death_pose.py`) — the clip exists for all seven, floor check, the end pose is held for
  200 ticks with inputs and hits thrown at it, `pose_off` restores the same state a fresh spawn has, command count per held tick.
- A picture for the user: the clip strip of one rig character and one stand-in (the beat sheet tool, `cb/beat_sheet.py`), about
  640 px wide, under `tools/dev/plan/combat/review/d/`.

## 4. Lane DS — the sequence, the room, the buttons, the fades (`wip/d-seq`)

Owns: `player/death/**` except the two contract files, `player/die`, `player/health_tick`, `player/health_calm`,
`player/on_respawn`, `player/hook_respawn`, `run/fail`, single guard lines where the audit of section 1 needs them (say which),
a new pack generator for the fade (below), a new suite `tools/dev/sim/dt/`. `load.mcfunction` / `uninstall.mcfunction`: single
lines. Generated files of other generators: through the generator only.

- **Fade** (to black on death, from black in the room, to black on 돌아가기, from black in the lobby): the client must do the
  blending, 20 fps steps are not good enough. Default technique: a title whose text is one glyph of a new pack font that draws
  a black rectangle larger than any screen, with `title … times <in> <stay> <out>` doing the fade. Read in the 26.3 client
  (`javap`, `$S/mcclient`) how the title alpha is applied to a bitmap glyph, how large a glyph may be drawn (provider `height`
  against the texture's cell size: the trap is cells over 256 px, a 2×2 texture scaled up is fine), and what a new `title`
  does to one that is fading. The title slot already carries the F5 crosshair (`view/xhair`, re-sent every 10 ticks) and the
  big titles (`vBig`, `ttlT`): the fade owns the slot while it runs and the crosshair comes back in the death room (the buttons
  are aimed with it). If the bytecode shows the title cannot do it, the fallback is a black text display in front of the
  camera with `background` / `text_opacity` interpolation — say why you fell back. A small generator
  (`tools/build_fade.py --resourcepack $RP`) writes the font + texture; idempotent; listed in the progress file.
- **The death room**: a black box of its own next to the selection space (same always-loaded chunk row; pick free coordinates and
  show they are free), built on first use like `lvup/room_build`. The player stands fixed, as in the selection space; the wall in
  front carries the title text, the buttons; the avatar stands between the player and the wall, at the middle of the picture, lit
  (`brightness`) so it is not a black figure on black. Work out the picture from the F5 camera's real geometry (README 13: the
  camera distance and height settings, 2.5 / 3.5 / 4.5 and 0.25 / 0.5 / 1) and from the plain first-person case; the three
  elements must be on screen and not overlap for every setting. Where the avatar entity itself goes (moved into the room and
  back out on 돌아가기, or left and copied) is your call after the audit; the lane DM contract supports moving `rlk_av`.
- The state machine lives in `player/death/**` with one score for the phase and one for the timer; `rlk:tick` pays one guarded
  line while nobody is dying.
- 돌아가기 ends in the same state a respawn gives today (`on_respawn`'s resets: health, elements, shield, `view/sync`,
  `view/input_stale`) without the vanilla death.
- Suite `tools/dev/sim/dt/test_death.py` (on lane ZE's simulator `tools/dev/sim/ze` or `cb/tests/lib`, whichever carries the
  player tick): a death in a room fight with mobs alive, in a boss fight, in a boss test, in the lobby (forced), in developer
  mode; the timeline; no damage / knockback / state change to the player after T 0; the run state identical at T 52+ to T −1
  (zones, doors, mobs, `#combat`); both buttons; 돌아가기's four outcomes; `/kill` still gives the vanilla path; a second
  death signal; `/reload` in each phase. Run the existing suites of what you touched (`cb/tests`, `hr/tests` `test_cam`,
  `test_flow`, `ident_hr`; `it/tests` if an item hook is touched).

## 5. Gates (each lane, on its final tree)

Regeneration twice (tree clean, same pack hash), `check_mboss_pack.py` 0, `rplint.py` 0, `atlas_px.py` ≤ 13.2 M, loadcheck
`0 function load failure(s)` with `Done (` in the log, the suites named above. The lead merges, reruns everything on the merged
tree and releases.
