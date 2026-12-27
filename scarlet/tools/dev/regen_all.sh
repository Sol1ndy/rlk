#!/bin/bash
# regen_all.sh [<pack dir>]: run every datapack-side Python generator of the scarlet/ pack in order, then the
# pack checker. Afterwards `git status` must list only the files your change owns, and a second run must change nothing
# (gate "regenerate twice -> identical").
# Order: mboss core (registry: scarlet, raiden) -> arenas (hr_field, rd_plane) -> 홍련 FX kit (--skip-rp) -> 홍련 module -> 라이덴's effects and module ->
#   the story: its effects, the place of 라이덴, the scenes -> the boss bar -> balance gauge -> parry / dodge glyph commands -> the HUD's strings -> beta skill effects -> 홍련's spoken lines -> the skip prompt -> check_mboss_pack; the wild valley map (field/**,
#   structure/field, the overworld dimension, the arena sky timeline) runs beside them from the start.
# The resource-pack side is NOT run here (README.md 「생성기와 빌드 순서」): the node builders
#   node tools/build_player_rig.mjs --datapack . --resourcepack <RP>   (also writes char/motion/**, char/cine/**: run it
#                                                                       after editing tools/player_motion/** or the rig builders)
#   node tools/build_scarlet_rig.mjs --datapack . --resourcepack <RP>
#   node tools/build_raiden_rig.mjs --datapack . --resourcepack <RP>   (라이덴 of the fight: models, clips, boss/raiden/rig/**, her manifest and blade track)
#   node tools/build_raiden_ghost.mjs --datapack . --resourcepack <RP>   (what she leaves behind when she teleports: boss/raiden/ghost/** and its models; reads the clips, after the rig)
#   node tools/build_raiden_rig2.mjs --datapack . --resourcepack <RP>   (라이덴 in her armour, phase 2: boss/raiden/rig2/**, raiden2_rig_manifest.json and raiden2_track.json; after her first rig)
#   node tools/build_raiden_ghost2.mjs --datapack . --resourcepack <RP>   (what the armour leaves behind when she teleports: boss/raiden/ghost2/** and its models; after the first ghosts)
#   node tools/build_raiden_rig3.mjs --datapack . --resourcepack <RP>   (라이덴 with five hands, phase 3: boss/raiden/rig3/**, raiden3_rig_manifest.json and raiden3_track.json; after her second rig)
#   node tools/build_raiden_ghost3.mjs --datapack . --resourcepack <RP>   (what she leaves behind in phase 3: boss/raiden/ghost3/** and its models; after the second ghosts)
#   node tools/story/poses.mjs                                        (the joints of the scenes' clips, tools/story/poses.json: after the clip files or a rig builder changed)
#   node tools/raiden/build_raiden.mjs --datapack . --resourcepack <RP>   (the models of 라이덴 and raiden/**: rlk:raiden/show, rlk:raiden/hide)
# and the RP halves of build_mboss_hr_fx.py / build_bossbar.py / build_balance.py / build_combat_fx.py / build_player_hud.py / build_skill_fx.py / build_dialogue.py / build_skip.py / build_post_fx.py / build_skin_room.py / build_skill_room.py /
# build_raiden_fx.py / build_story_fx.py / build_story_surf.py (--resourcepack <RP>), build_field_rp.py and field_door_rp.py (the valley's blocks, the gate to 일심정토; --resourcepack <RP>),
# build_fade.py (paints the pointer with pointer_paint.py: numpy), build_blank_tex.py.
# Each generator's output goes to one log file, shown only on failure. Log dir: $RLK_REGEN_LOGDIR (default: mktemp in $TMPDIR).
DP=$(cd "$(dirname "$0")/../.." && pwd)
for a in "$@"; do DP=$a; done
cd "$DP" || exit 2
if [ -n "$RLK_REGEN_LOGDIR" ]; then mkdir -p "$RLK_REGEN_LOGDIR"; LOG=$(mktemp "$RLK_REGEN_LOGDIR/regen.XXXXXX.log")
else LOG=$(mktemp "${TMPDIR:-/tmp}/rlk_regen.XXXXXX.log"); fi
fail=0
run() { echo "== $*"; if ! timeout 900 python3 "$@" > "$LOG" 2>&1; then echo "FAILED: $*"; tail -20 "$LOG"; fail=1; fi; }
# the wild valley map (tools/dev/plan/split/map.md) is the slow one (about 45 s on 4 CPUs) and shares no output with the others (only
# the module tools/field_terrain.py with the arena theme): it runs beside them, and its result is read at the end
FLOG="$LOG.field"; echo "== tools/build_field.py (beside the others)"
timeout 900 python3 tools/build_field.py > "$FLOG" 2>&1 & FPID=$!
run tools/build_mboss_core.py
run tools/build_mboss_arena.py
run tools/build_mboss_hr_fx.py --skip-rp
run tools/build_mboss_scarlet.py
# 라이덴 (tools/mboss_raiden): her effects, then her module (it reads which effects there are). Her rigs: node tools/build_raiden_rig.mjs, build_raiden_ghost.mjs, build_raiden_rig2.mjs, build_raiden_ghost2.mjs, build_raiden_rig3.mjs and build_raiden_ghost3.mjs, before both
run tools/build_raiden_fx.py --skip-rp
run tools/build_mboss_raiden.py
# the story (tools/story): story/fx/** and story/surf/** (datapack only here; fonts, models, pictures and the shader with --resourcepack), then the scenes (they read the rigs: after the node builders)
run tools/build_story_fx.py
run tools/build_story_surf.py
run tools/build_story.py --strict
# the boss bar (HP squares, gauge): bossui/** (datapack only here; the font and the blank bar with --resourcepack)
run tools/build_bossbar.py
# balance gauge (combat overhaul lane B): rlk:bal/** (datapack only here; the font with --resourcepack)
run tools/build_balance.py
# parry / dodge effect glyph commands: player/def/fx/g/** (datapack only here; the font with --resourcepack)
run tools/build_combat_fx.py
# the HUD (gauges bottom left, skill panel bottom right): player/hud/def (datapack only here; font, shader and blank sprites with --resourcepack)
run tools/build_player_hud.py
# beta skill effects and sounds: player/sk/fx/** (datapack only here; the font with --resourcepack)
run tools/build_skill_fx.py
# 홍련's spoken lines: view/talk/** (datapack only here; the fonts and the lotus with --resourcepack, the shader with build_player_hud.py)
run tools/build_dialogue.py
# the skip prompt of the cutscenes: view/skip/** (datapack only here; its font with --resourcepack, the shader with build_player_hud.py)
run tools/build_skip.py
# the white room of the skins: settings/room/slide/**, figs, and the check of the numbers it shares with the hand-written commands (the resource-pack half with --resourcepack)
run tools/build_skin_room.py
# the post effects the datapack puts on (/posteffect add ... rlk:<name>): every one is in the registry (the resource-pack half with --resourcepack)
run tools/build_post_fx.py --check
# the skill screen in the skins' white room: settings/room/sk/g/** (what the avatar does on each page; the player's scores that are kept: read out of the skills' functions, so after them) and the
# check of its table and of the numbers it shares with the hand-written commands (the resource-pack half with --resourcepack; needs Pillow)
run tools/build_skill_room.py
if ! wait $FPID; then echo "FAILED: tools/build_field.py"; tail -20 "$FLOG"; fail=1; fi; rm -f "$FLOG"
run tools/check_mboss_pack.py
tail -1 "$LOG"; rm -f "$LOG"
echo "== done (failures: $fail)"; exit $fail
