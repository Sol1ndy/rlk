# Round Y, lane YC (cutscenes: the purple shape, the approaches) — progress

Branch `wip/y-cam` (from `origin/wip/y` 9d1447fb8), worktree `<S>/cb/wt_yc`, pack copy `<S>/rp_yc` (from `<S>/rp_rel5`, the 11-16
release pack; unchanged by this lane: `diff -rq rp_rel5 rp_yc` is empty); `<S>` = the scratchpad of `y_brief.md`. Contract:
`y_brief.md` §2 "YC" 1-2, §3 (+ `h_common.md`, `v_brief.md` §4). Scratch `<S>/cb/yc/`: `mksim.sh [dir]` (a fresh copy of
`tools/dev/sim` with the old scratchpad paths rewritten, default `sim/`), `suite.sh <tag> <tests…>`, `fullregen.sh <rounds>` (README
0-4 order, tree / pack hashes), `dbg.sh <her clips> <actor clips> <dir>` (debug frames), `shots.sh <seq> <ticks> <out.jpg>` (a sheet
through the built cameras, FOV 90; env `DBG=<dir>`), `probe/probe.sh`, `probe/probe2.sh` (the real 26.3 server), `tools/`
(`stbz.py` a port of stb_image 2.30's inflate; `approach.py` the gap per tick / every closing run; `leftovers.py` test_flow's whole
fight with a watch on every held tick; `dump_real.py`, `geo.py`), `dis/` (javap output), `out/` (logs, sheets).

## Steps
- [x] 1a the purple shape: the screenshots measured, the client's render path and the pack against the jar, the fight in the
      simulator with a watch on every held tick, the real server
- [x] 1b the hold no longer relies on the pack: both living bodies shrunk and unlit, the fight's furniture out of view
      (`mboss/cam/veil*`), the fight's cards / her ghost form at a locked start; test_cam `veil`, test_seq R15
- [x] 2 the approaches: the table, E4 of the ending rebuilt (standoff → coil → burst → hard stop → freeze, cameras, impact), impact
      layers on CS1's and E2's locks; test_contact `approach`; sheets
- [x] docs (README 홍련 FN-cam / 0-8 / 0-9 Y①–Y⑤, hr_design §3.5 rows), gates, push

## 1. The purple shape
**What could be established, and what could not.** Nobody can run the client here, and no state of the datapack reproduces a
purple figure in the simulator, so the identification below is an inference from the two screenshots; it is not a reproduction.

Measured in the screenshots (`review/y/shot_42.jpg`, `shot_43.jpg`; both are the ENDING: E11 "the actor" 556-616 and, seconds
later — the chat line "Saved screenshot" of the first is still up — E12 "turning away", line 19, 628-670):
- shot_43: the tinted block is x 860-960, y 490-650 of the 2000 x 1070 picture, over her right arm. From E12's camera
  (the simulator: viewpoint 880.71 / 202.5 / 12.97, yaw −157.5, pitch 2.8; her body at 881.48 / 201 / 11.12; FOV 90 from her
  head's size) the right arm of a husk in the zombie pose — the framework body stands exactly there, model scale 1.0625, arms
  80° forward (`HumanoidModel.createMesh`, `LayerDefinitions`) — projects to x 862-976, y 519-633: seen end-on. Colour: her
  bare shoulder there is the skin tone (255, 242, 235); measured (211, 166, 197). 15 % (the spectator ghost's alpha, colour
  `0x26FFFFFF`: `LivingEntityRenderer.submit`) of the client's missing-texture magenta (`0xF800F8`,
  `MissingTextureAtlasSprite`: the top-right quadrant, which holds both arms' UVs 40-56 / 16-32) over that face, lit 0.8,
  gives (203, 165, 190). The vanilla husk texture (tan, arms (122, 108, 78)) would give (188, 178, 169): not it.
- shot_42: a translucent column 0.22 b (4 px of a player model) wide from the actor's shoulder to the floor beside it, lilac over
  the white sleeve — a second figure standing at the stage origin = the avatar's place, as the user says.
So both shapes are the two LIVING entities of a hold (her body's husk; the avatar's mannequin, skin `rlk:skin/blank`) drawn as
spectator ghosts with a texture that is not our transparent one — with the colours of the client's missing texture.
What does NOT explain it (checked):
- the pack: `rlk_hud_resourcepack.zip` 11-16 (`<S>/out/`) holds all three blank PNGs (96 bytes, 64 x 64 RGBA, alpha 0), at the
  paths the 26.3 client reads (`HuskRenderer`: `textures/entity/zombie/husk.png`; `ClientAsset$ResourceTexture`: `textures/<path>.png`);
- the PNG: IHDR / IDAT / IEND with correct CRCs; `PngInfo.validateHeader` passes; a port of stb_image 2.30's inflate
  (`tools/stbz.py`, incl. its end-of-stream rule) decodes the one dynamic-Huffman block to the same 16 448 bytes as zlib;
- the shader: with alpha 0 the model writes nothing in 26.3's order-independent transparency either (`entity.fsh`, `oit*.glsl`:
  absorbance 0, accumulated colour 0), and the outline pass discards on the texture's alpha;
- the datapack: test_flow's whole fight (the real core, a perfect parrier) with a watch on every held tick
  (`tools/leftovers.py`): the only living entities are the husk and the avatar; her rig's stored looks are normal; no fight
  entity outlives a sequence start in the real tick order.
Why the user's client shows the missing texture for both files cannot be decided from here (an older pack would give a tan
husk, not this; a pack listed above ours, a failed reload or a load error would). **Asked of the user (README 0-9 Y①): the lines
of `logs/latest.log` that name `husk` or `skin/blank`, and the resource-pack list.**

**The fix does not depend on the answer** (`mboss/cam/veil_in` / `veil` / `veil_one` / `unveil`, `tools/build_mboss_core.py`,
`tools/mboss_lib.py` CAM_GHOST_SCALE …):
- the first held tick: both living bodies get the scale modifier `rlk:mb_cam` −0.9375 `add_multiplied_total` (0.0625, the
  attribute's minimum; the base is not written) and `Glowing:0b`: a 12-cm ghost at their feet (inside her shins while she stands;
  on the floor at the stage origin) and nothing at all beyond a few blocks (`Entity.shouldRenderAtSqrDistance`), whatever texture
  the client uses. The hand-back removes the modifiers before `mboss/cam/back` aims the player at her eyes.
- other things that would stand in a shot and that no earlier round covered (each proven possible by reading the code, none
  proven to be in the screenshots): the player's shield shell (`rlk_shfx`: six translucent panels + ◈ marks round the avatar;
  `view/tick` rests in a hold, so the shell stayed frozen at the avatar's place for the whole sequence — kind 13 is lilac
  `#C58BFF`, the colour of shot_42's sleeve and of a small lilac glyph beside the actor's hand), 아를레키노's marks and the element
  gauge riding her body, the dodge's ghost (a glowing invisible mannequin, 8 t), the parry / dodge cards: hidden (`view_range 0`,
  tag `rlk_mb_veil`) or removed for the hold, back at the hand-back (the shell is killed: `view/shield_fx` makes it anew).
- a locked sequence's start (`seq.FIGHT_CLEAN`): the blade's trail cards (`rlk_hr_tr`) go, the ghost form is taken back.
Checks: test_cam `veil` (V0-V3: a hold started with a shield shell, marks, a gauge, effect cards and the glowing ghost in the
world → from the first held tick only the two bodies, at 0.0625, unlit, no furniture in view; all back at the hand-back; a
second hold), test_seq R15 (every held tick of every sequence run), the simulator's entities now carry `glow` / `vr` / the
scale their modifiers leave (`camsim.looks`, `scale_of`; `seqsim` records `ghosts` and `furniture`).
Real server (`probe/y1.log`, `y2.log`): husk Scale 1.0 → 0.0625 (base 1.0, the modifier in its NBT) → 1.0; the mannequin
1.0 → 0.0625 → 1.0, `Glowing` off; a `rlk_shfx` text display and a `rlk_armk` block display `view_range 0.0f` and tagged, the
effect card killed, the ghost sent away; after `unveil`: the shell gone, the mark `1.0f`, no tag left; 0 load failures.

## 2. The approaches (her pelvis to the actor's waist on the floor plane; `tools/approach.py`)
| sequence | what | before: ticks · closed · peak | after | |
|---|---|---|---|---|
| cs1 6-10 | S2 her lunge onto the raised guard, the lock at K1 | 4 t · 6.75 b · 1.72 b/t | the same | + sparks from the contact tick, the heavy clash |
| ending 49-54 | E2 both lunge, the lock at KE2 | 5 t · 2.18 b · 0.90 b/t | the same | + the gold card and the heavy clash at 56 |
| ending 150-188 | **E4 both run in, cut meets cut at KE5 (190)** | **38 t · 7.79 b · 0.28 b/t** (her root 0.17, the actor's 0.11) | **6 t (181-187) · 8.11 b · 1.50 b/t** (her root 1.04, the actor's 0.42) | rebuilt |
| repel 0-6 | R0 her dive onto the guard | she starts 1 b above the lock (the gauntlet's dive continued): no approach | — | — |
| repel 26-36 / 61-70 / 118-129 | the yank into the grab, the pass-by, the kick | declared contact rows (round X) | — | — |
| ending 118-123 | E3 the actor's dash-cut at air (she springs away) | 5 t · 1.42 b · 0.41 b/t | the same | not a clash |
| intro 1234-1258 | I16 her leap to the fight mark | 24 t · 6.65 b (her root 1.0 b/t on the arc) | the same | not a clash (declared, `CINE_WALKS`) |
| intro 20-100 / 1041-1148, ending 1094-1154 | walks (the actor in, she off the rock, the greeting) | 0.08-0.11 b/t | the same | story walks (declared) |

**E4 rebuilt** (the events `run` 150 and `clash` 190 and the ending's length are kept; `E4 = {coil 174, dash 181, stop 187}` in
`scarlet_cine.mjs`, `E4T` in `clips.mjs`, `E4_*` in `seq.py`):
- the standoff 150-174: she holds a low ready stance at f 11, the sword back at her left hip; the actor takes two measured steps
  back to the stage origin (150-166), the sword low and back;
- the coil 174-180: both sink over the rear leg, wound back (her pelvis 0.62 → 0.50 b, the actor's waist 0.71 → 0.59);
- the burst 181-187: her root 11 → 4.75 in 6 t (thrown flat 0.45-0.5 b ahead of it, off the ground, the blade trailing), the
  actor's 0 → 2.5 (airborne, the blade coming up over the shoulder); the leap's burst + a sweep, dust rings where each stood,
  her afterimages 182 / 184 / 186;
- the hard stop 187 (dust rings, the landing thud), the cuts 188-189, the clash 190: the cut to the close shot on the impact, the
  gold flash (0 / 6 / 6), the gold card, sparks 190-192, arcs, the kit's big clash under the layers of round W's perfect-parry
  stack (`seq.CLASH_HEAVY`); both figures still 190-192, the lock held to 204;
- cameras: E4 the standoff (side, 8 b, drifting in 150-164), her coiling (166-178), the burst (a low side shot that pushes in
  181-188 from 6.6 to 3.4 b toward the meeting point), E5 (190).
Checks (test_contact `approach`, `api.CINE_APPROACH` / `CINE_APPROACH_RULE` / `CINE_WALKS`): per approach a coil of ≥ 4 t in
which the gap holds (≤ 0.3 b) and a figure winds up; a burst of ≤ 8 t closing ≥ 2 b at a peak ≥ 0.8 b/t; the hard stop (roots
≤ 0.12 b/t after it); the freeze (both hilts and her body ≤ 0.03 b/t on the two ticks after the contact); no other run of ticks
closes the two by 1.5 b or more outside the declared walks and contact rows. The old tree fails the burst row (38 t, 0.28 b/t).
The gap rule (test_contact `gap`, ≥ 1.5 b outside the rows) and the two-figure framing (test_seq F5 at 70 / 90 / 110: the two new
wide shots are `full`) hold.
Sheets (FOV 90): before `<S>/cb/yc/out/a_end_e4.jpg`, after `<S>/cb/yc/out/b_end_e4_final.jpg` (150-192, every tick of the
burst), `a_end_e2.jpg`, `a_cs1_s2.jpg`. Looked at: the after strip reads as a face-off and two figures rushing each other with
the picture closing in; in stills the dash poses are small until ~185 (the wide shot must hold both at FOV 70); the sheets do
not draw dust, afterimages, flashes or interpolation.

## Deviations
- **The purple shape is not proven** (above): the cause on the user's client is inferred, not reproduced; the fix covers every
  mechanism found, independent of the pack, and the README asks for the client log.
- **A 12-cm ghost can remain** at her feet / the stage origin on a client whose blank textures do not work (scale has a floor of
  0.0625; nothing in vanilla hides a living entity from a spectator). On a client where they work nothing is drawn, as before.
- **CS1's lunge and E2 were not re-timed**: both already are bursts (4-5 t, 1.72 / 0.90 b/t) with a held wind-up and a still
  lock; they got impact layers only. The repel's dive starts on the contact (the gauntlet's own dive is the approach).
- **I16 (her leap of the intro, 24 t on a 4.5-b arc)** is not an approach to a clash and is left; declared in `CINE_WALKS`.
- `tools/mboss_scarlet/api.py` (lane VB's file in round V): only the new tables `CINE_APPROACH`, `CINE_APPROACH_RULE`, `CINE_WALKS`.
- test_cam C2: a held tick 24 → 30 commands, the first held tick 56 → 68 (limit 70), the release 58 → 66 (the veil).

## Requests
- **YP**: none of your files were edited. `mboss/cam/veil` calls `rlk:player/def/fx/ghost_out` (as its own end does) for a ghost
  alive in a hold and kills `@e[tag=rlk_cb_fx,type=!minecraft:mannequin]` at the hold's start; it hides `rlk_shfx` displays
  (`view_range 0`, tag `rlk_mb_veil`) and kills them at the hand-back, relying on `view/shield_fx` to rebuild the shell
  (`execute unless entity @e[tag=rlk_shfx,limit=1] … run function rlk:view/shield_on`): keep those names, or tell the lead.
  If the double dodge's removal changes `player/def/fx/**` tags (`rlk_cb_fx`, `rlk_cb_ghost`), `mboss_lib.CAM_FX_TAG / CAM_FX_GHOST` follow.
- **Lead**: the pack is unchanged (no new file). The release note should ask the user for `logs/latest.log` if a shape remains.
  test_cam D1 now also excuses ident_hr groups whose name starts with `round Y` (lane YP's).

## Pack files
None (`diff -rq <S>/rp_rel5 <S>/rp_yc`: empty; atlas 13 109 184 px).

## Gates (the final tree; suites from a fresh copy of `tools/dev/sim` outside the tree; logs `<S>/cb/yc/out/g*_*.txt`)
| gate | result |
|---|---|
| full regeneration (README 0-4 order: scarlet rig, hr fx, bossbar, combat fx, player rig + actor, player audio, blank tex, `regen_all.sh --mobs`, bf / fg fx) twice | the same tree hash `29776e59510e0405` and pack hash `3530815e55d904ce` both rounds; a third round on the committed tree: `git status` empty |
| `check_mboss_pack.py` | 0 problems (4 mid-boss, 4 chapter, 3 special modules, 7 arenas) |
| loadcheck `yc1` (26.3 server) | 0 function load failures, `Loaded 1871 advancements`, `Done (1.437s)!` |
| the real-server probes `y1` / `y2` | the veil as written (above); 0 load failures |
| `rplint.py rp_yc` / `atlas_px.py` | 0 problems / 13 109 184 px (13.109 M); `diff -rq rp_rel5 rp_yc` empty |
| test_cam | ALL (172 checks; new `veil` V0-V3; C2 30 / 68 / 66 commands) |
| test_seq | ALL (578 checks; new R15 x 6 runs; the ending's 29 shots; 1404 s) |
| test_contact | 119 / 119 (new `approach`: 13 checks; gap: unchanged floors) |
| test_cine / test_actor / test_rig / ev_dry | 172 / 172, 157 / 157, 162 / 162, 82 / 82 |
| test_flow / test_vi / test_wi / test_body | 40 / 40, 208 / 208, 215 / 215, 331 / 331 (310 fight runs, 0 ticks nearer than 1.4 b) |
| test_scarlet / test_blade / test_metro | 48 / 48, 347 / 347, 33 / 33 |
| cb: test_cb / chainparry | 402 / 402, 624 / 624 perfect (0 exceptions) |
| ident_hr / gen_check_hr | passes (no file outside the lanes' allow-lists: no round Y group needed for this lane) / 28 of 28 (1888 s) |

## Only a person in the game can check
README 0-9 「홍련 — 라운드 Y」 Y①–Y⑤: no purple shape at her or at the avatar's place (E11 / E12, CS1, the repel); with a
shield up the shell is gone during a cutscene and back after it; her hit box / the avatar's size after a hand-back; E4 reads as
a rush (speed, no teleport look, the sound level); the added impact on CS1's and E2's locks.

## How to run
```bash
S=<scratchpad>; W=$S/cb/wt_yc/roguelike; Y=$S/cb/yc
$Y/fullregen.sh 2                                   # README 0-4 order twice: the same tree and pack hash
$Y/suite.sh g1 test_cam test_seq test_contact test_cine test_actor test_rig ev_dry test_flow test_vi …
$Y/dbg.sh ending ending $Y/dbg_b && $Y/mksim.sh && DBG=$Y/dbg_b $Y/shots.sh ending 150,164,170,178,181,183,185,187,189,190 out.jpg
python3 $Y/tools/approach.py $W [ending 172 194]    # every closing run / the gap per tick
$Y/probe/probe.sh $W y1; $Y/probe/probe2.sh $W y2   # the veil on the real server
```
