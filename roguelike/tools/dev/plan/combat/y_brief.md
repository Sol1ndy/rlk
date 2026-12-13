# Round Y — the user's notes on the 11-16 build (lead, 11-30)

`S` = `/tmp/claude-0/-home-user-rlk/2f5e7b47-ba2f-58bc-b880-1598991e2f8e/scratchpad`. Earlier briefs (`h_common.md`,
`v_brief.md` §4, `w_brief.md`, `x_brief.md`) still apply to what this file does not change.

## 1. The user's words (11-30, verbatim) and two screenshots (`review/y/shot_42.jpg`, `shot_43.jpg`)
1. 「아바타 위치에 보라색 허스크 테두리가 보여.」 — shot_42: a cutscene shot of the actor (아를레키노's body, the blue cine sword) on
   the crimson field; a translucent pink-purple humanoid shape overlaps the actor's left arm and runs down beside the body
   to the floor. shot_43: the ending (line 「이제 정말 가야겠네.」, drawn correctly in the lower box); the same kind of
   pink-purple translucent shape sits on 홍련 — blocks at both shoulders pointing forward like a zombie's arms.
2. 「그리고 두 아바타가 서로에게 다가가며 칼을 맞대는 장면에서, 다가가는 속도가 너무 느려. 컷신에 긴장감이 없어. 속도감을 주면 좋을 것 같아.」
3. 「그리고 더블 닷지는 없애.」
4. 「비전투 시 달리기 속도 증가가 어색해. 일단 수치를 좀 줄여보자.」
5. (a question about `tick rate 60`; the lead answers it — no work.)

## 2. Lanes
### YC — cutscenes (the purple shape, the approaches)
1. **The purple shape.** Find exactly which entity it is in each screenshot and why it is drawn, and remove it for good.
   What is known: during a locked cutscene the player is a spectator, and a spectator sees invisible living entities as
   translucent ghosts (`review/v/client_facts.md` §3: 15 % white × the entity's texture; armor / item layers draw as
   usual); round V hid her hit-box husk with a transparent `entity/zombie/husk.png` (`tools/build_blank_tex.py`) and the
   avatar mannequin with a blank skin, and the round W review of the 11-12 build saw no ghosts. So something changed or
   was never covered. Candidates to check against the screenshots' shapes and colours (do not assume — prove it): a husk
   that is not using the blanked texture (a different entity type or variant, a baby, a texture path that the 26.3 client
   resolves elsewhere — read the client jar `$S/mcclient/client.jar` with `javap` and list its `assets/minecraft/textures/
   entity/zombie*` paths; a missing texture renders magenta/black, which at low alpha is purple); a glowing outline or a
   team colour (the perfect-dodge ghost's outline team, target highlights, the beat's tint) left on an entity when a
   sequence starts; an armor / held-item layer; the round X additions (`core/guard`, `core/sep`, the body rule) or the
   beat (the stand-in rig, the rocked-back tilt, NoAI toggles) leaving something at the avatar's place; the mob lure;
   the pink being the body tint of the perfect dodge (`custom_model_data` tint) stuck on parts. Fix the cause, and add a
   build-time / simulator check that fails if, on any held tick of any sequence, a living entity that a spectator could
   see (not blank-textured, or glowing, or wearing / holding anything, or carrying a tint) exists in the arena.
2. **The approaches are slow; no tension.** Every moment where the two figures close in to cross blades — CS1's
   approach and clash, the repel's dive / lock, the ending's rise, lunge and clashes, the ground exchange — must have
   speed: the gap is closed in a burst (a dash / lunge covering the distance in ≤ 6–8 ticks, not a walk), with
   anticipation (a held crouch / coil of 4–8 ticks) and a hard stop at blade contact, motion that reads fast (large
   displacement per tick with display interpolation, a low driving pose, trailing cloth / hat / blade trail, speed
   streaks or dust kicked up, an afterimage), the camera helping (a short push or whip with the dash, a cut on the
   impact, a brief hold on the lock), and impact (spark burst, flash, a heavy clash sound — the round W parry stacks —
   and a 1–2 tick freeze of both rigs at contact). Review every two-figure sequence's pacing, list each approach with
   its current duration in ticks and distance, and rebuild the slow ones; keep the story beats, the verbatim lines and
   their order, the end states, the body-gap rule of round X (`test_contact` gap) and the two-figure framing checks
   (FOV 70 / 90 / 110). Sequence lengths may change: update every dependent number and test.
Owner: `tools/mboss_scarlet/{seq,cam}.py`, `tools/scarlet_cine.mjs`, the actor (`tools/player_motion/cine/**`,
`tools/build_player_cine.mjs`), `tools/build_blank_tex.py`, the camera parts of the core, and whatever the purple
shape's cause turns out to be.

### YP — the player
1. **The double dodge is removed** (the user: 「더블 닷지는 없애」): no second move on a second press — the cartwheel, its
   clips (`dash2`), its stand-in rig path, its sounds, `#dgSide`, the chained cooldown and every test of it go. What
   remains: the plain dodge (twist with no direction, lunge-step with a direction, the back-step when an attack is
   avoided) and the perfect dodge. A second press inside the cooldown does nothing, as before the double dodge existed.
   Keep the cooldowns (18 t, 12 t after an avoided attack; 질주) and windows.
2. **Out-of-combat sprint**: the user finds ×3 awkward and wants the number lower for now: `#viewSprintOoc` 300 → **200**
   (walking × 2). Also look at *why* it looks awkward and fix what is cheap: the avatar's run cycle does not speed up
   with the body (feet slide), the turn / stop is abrupt at that speed, the camera — say what you find; a stride that
   keeps pace with the speed (clip rate or stride scaled by the speed ratio) is in scope if the rig supports it.
Owner: `data/rlk/function/player/**`, `view/**`, the player rig and clips (not `cine/`), `tools/build_combat_fx.py`,
the cb suites.

## 3. Common
Base `origin/wip/y`; branches `wip/y-cam`, `wip/y-player`; worktrees `$S/cb/wt_yc`, `$S/cb/wt_yp`; pack copies
`cp -r $S/rp_rel5 $S/rp_y<c|p>` (`rp_rel5` = the 11-16 release pack); progress files `y<c|p>_progress.md`. Commit
trailer (exactly; no model name anywhere else):
```
Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_019wi9c7roqDDkFi2TvFWw6G
```
Gates as in the earlier rounds (the lanes' suites incl. test_body, test_contact, test_wi, test_vi, test_cam, test_seq,
test_cine, test_actor, test_cb, chainparry, test_metro, ident_hr with a 'round Y …' allow group — extend test_cam D1's
prefix tuple —, gen_check_hr; `check_mboss_pack` 0; loadcheck 0 with `Done (` — if the server hangs on stop after
`Done (`, kill that java process and rerun once; rplint 0; atlas ≤ 13.2 M (the pack is at 13.109 M); full regeneration
in README 0-4 order twice with no diff). Nobody can run the client here: verify in the bytecode what you can, render
and look at what you build, list what only the user can check. Update the README where behaviour changes.
