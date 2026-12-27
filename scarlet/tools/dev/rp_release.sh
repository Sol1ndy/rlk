#!/bin/bash
# rp_release.sh <풀어 둔 이전 리소스팩> <도장, 예: 12-23> <한 줄 설명> <나올 zip> — 이전 리소스팩의 사본에 이 팩의 생성기(build_player_rig.mjs · build_scarlet_rig.mjs · raiden/build_raiden.mjs · build_raiden_rig.mjs · build_raiden_ghost.mjs · build_raiden_rig2.mjs · build_raiden_ghost2.mjs · build_raiden_rig3.mjs · build_raiden_ghost3.mjs · build_raiden_fx.py · build_mboss_hr_fx.py · build_story_fx.py · build_story_surf.py · build_field_rp.py · field_door_rp.py · build_combat_fx.py ·
# build_fade.py · build_skin_room.py · build_skill_room.py · build_player_hud.py · build_bossbar.py · build_balance.py · build_skill_fx.py · build_dialogue.py · build_skip.py · build_post_fx.py · build_intro_cards.py)가 만드는 모델 · 텍스처 · 글꼴 · 셰이더를 덮어쓰고, pack.mcmeta 의 설명(도장)과 README.md(tools/dev/rp_README.md + 버전 기록)를 새로 써 zip 으로 묶는다. 이전 폴더는 그대로 둔다. 바뀐 파일 목록을 찍는다.
set -eo pipefail; [ $# = 4 ] || { sed -n 2,3p "$0"; exit 1; }
H=$(cd "$(dirname "$0")/../.." && pwd); W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; Z=$(realpath -m "$4"); O=$(realpath "$1")
cp -r "$O" "$W/rp"; node "$H/tools/build_player_rig.mjs" --datapack "$H" --resourcepack "$W/rp"
# (홍련의 몸 모델: 함수와 궤적 표는 임시 폴더로 나가고 리소스팩의 모델 · 그림만 남는다. 그림자 모습 items/mboss/scarlet/sh/* 는 그 자세가 있는 동작을
# 풀어야 나오므로 scarlet_cine.mjs 의 SHADOWS 에 있는 동작을 모두 고른다)
C=$(node --input-type=module -e 'const m = await import(process.argv[1]); console.log([...new Set(Object.values(m.SHADOWS).map(([clip]) => clip))].join())' "file://$H/tools/scarlet_cine.mjs")
node "$H/tools/build_scarlet_rig.mjs" --resourcepack "$W/rp" --datapack "$W/rig" --only "$C" | tail -1
# (라이덴의 모델: 아이템 모델과 그림, 아이템 셰이더가 읽는 include/raiden.glsl)
node "$H/tools/raiden/build_raiden.mjs" --resourcepack "$W/rp" --datapack "$H" | tail -1
# (싸우는 라이덴: 창과 몸의 모델, 순간이동할 때 남는 허물의 모델. 함수 · 목록 · 궤적은 임시 폴더로 나간다. 효과의 글꼴 rlk:mboss_rd 와 그 그림은 numpy 가 있어야 한다)
node "$H/tools/build_raiden_rig.mjs" --resourcepack "$W/rp" --datapack "$W/rig_rd" | tail -1
node "$H/tools/build_raiden_ghost.mjs" --resourcepack "$W/rp" --datapack "$W/rig_rd" | tail -1
node "$H/tools/build_raiden_rig2.mjs" --resourcepack "$W/rp" --datapack "$W/rig_rd" | tail -1
node "$H/tools/build_raiden_ghost2.mjs" --resourcepack "$W/rp" --datapack "$W/rig_rd" | tail -1
node "$H/tools/build_raiden_rig3.mjs" --resourcepack "$W/rp" --datapack "$W/rig_rd" | tail -1
node "$H/tools/build_raiden_ghost3.mjs" --resourcepack "$W/rp" --datapack "$W/rig_rd" | tail -1
python3 "$H/tools/build_raiden_fx.py" --datapack "$H" --resourcepack "$W/rp"
python3 "$H/tools/build_mboss_hr_fx.py" --datapack "$H" --resourcepack "$W/rp"
# (이야기의 장면: 효과의 글꼴 rlk:op 와 검기의 모델, 일심정토의 물과 하늘(rlk:op/place)과 그 셰이더 조각. numpy 와 Pillow 가 있어야 한다)
python3 "$H/tools/build_story_fx.py" --datapack "$H" --resourcepack "$W/rp"
python3 "$H/tools/build_story_surf.py" --datapack "$H" --resourcepack "$W/rp"
# (전장: 억새 · 벚꽃 · 장대의 블록 모델과 그림, 글꼴 rlk:field 의 달과 안개, 바람 셰이더. numpy 가 있어야 한다)
python3 "$H/tools/build_field_rp.py" --datapack "$H" --resourcepack "$W/rp"
# (일심정토로 통하는 문과 그 둘레: 도리이 · 바위 · 초 · 꽃 · 물 · 뒤의 길의 모델과 그림, 글꼴 rlk:door 의 안개와 빛. numpy 와 Pillow 가 있어야 한다)
python3 "$H/tools/field_door_rp.py" --resourcepack "$W/rp"
# (패링 · 닷지 · 예고의 글꼴 rlk:cb 와 그 그림: numpy 가 있어야 한다)
python3 "$H/tools/build_combat_fx.py" --resourcepack "$W/rp"
# (사망 화면: 검은 방과 그 화면을 고정하는 셰이더, 가상 마우스 포인터의 그림(글꼴 rlk:death)과 셰이더. numpy 가 있어야 한다)
python3 "$H/tools/build_fade.py" --resourcepack "$W/rp"
# (스킨을 고르는 흰 방: 안감과 그 그림, 그것을 그리는 셰이더 조각. numpy 와 Pillow 가 있어야 한다)
python3 "$H/tools/build_skin_room.py" --datapack "$H" --resourcepack "$W/rp"
# (그 방의 스킬 설명: 글과 표지의 그림, 무대의 렌즈와 이펙트의 먹빛을 담은 셰이더 조각. numpy 와 Pillow 가 있어야 한다)
python3 "$H/tools/build_skill_room.py" --datapack "$H" --resourcepack "$W/rp"
python3 "$H/tools/build_player_hud.py" --datapack "$H" --resourcepack "$W/rp"
# (보스의 체력바와 게이지: 글꼴 rlk:bossbar, 투명한 흰 보스바. 그 아래의 균형치와 몹의 균형치: 글꼴 rlk:bal. 색과 부드러운 가장자리는 위의 build_player_hud.py 의 셰이더)
python3 "$H/tools/build_bossbar.py" --datapack "$H" --resourcepack "$W/rp"
python3 "$H/tools/build_balance.py" --resourcepack "$W/rp"
# (베타 스킬 이펙트의 글꼴 rlk:skfx 와 그 그림: numpy 가 있어야 한다)
python3 "$H/tools/build_skill_fx.py" --resourcepack "$W/rp"
# (홍련의 대사: 글꼴 rlk:talk · rlk:talk_n, 연꽃, 글꼴의 라이선스. 셰이더는 위의 build_player_hud.py 가 쓴다)
python3 "$H/tools/build_dialogue.py" --datapack "$H" --resourcepack "$W/rp"
# (컷신의 건너뛰기 표시: 글꼴 rlk:skip 과 그 그림. 셰이더는 위의 build_player_hud.py 가 쓴다)
python3 "$H/tools/build_skip.py" --datapack "$H" --resourcepack "$W/rp"
# (화면 전체에 거는 효과: post_effect · shaders/post · textures/effect)
python3 "$H/tools/build_post_fx.py" --datapack "$H" --resourcepack "$W/rp"
# (등장 장면의 카드: 글꼴 rlk:intro 와 그 그림. numpy 가 있어야 한다)
python3 "$H/tools/build_intro_cards.py" --resourcepack "$W/rp"
# (여기까지가 생성기다. 데이터팩이 쓰지 않는 파일을 지우고 검사한다: 문제가 있으면 멈추고 zip 을 만들지 않는다)
python3 "$H/tools/dev/rp_trim.py" "$W/rp" --datapack "$H"
python3 "$H/tools/dev/rplint.py" "$W/rp"
# (아이템 그림을 모두 까는 판이 4096 × 4096 에 드는가: 넘으면 두 배로 커져 그래픽 메모리가 두 배 든다)
python3 "$H/tools/dev/atlas_px.py" "$W/rp"
python3 - "$W/rp" "$2" "$3" "$H/tools/dev/rp_README.md" <<'PY'
import re, sys
rp, stamp, note, doc = sys.argv[1:]
p = rp + '/pack.mcmeta'; t = open(p, encoding='utf-8').read(); t, n = re.subn(r'("description": )"[^"\n]*"', lambda m: m[1] + '"라이덴 · 홍련 전투 · 빌드 ' + stamp + '"', t); assert n == 1, 'pack.mcmeta 에 설명이 없음'; open(p, 'w', encoding='utf-8').write(t)
# README.md = tools/dev/rp_README.md + 버전 기록(이전 팩의 README 에서 이어받고 맨 위에 이번 줄)
p = rp + '/README.md'; t = open(p, encoding='utf-8').read(); m = re.search(r'^- \d+-\d+\w* · ', t, re.M); assert m, '이전 README.md 에 버전 기록이 없음'
v = t[m.start():]; v = v if v.startswith(f'- {stamp} · ') else f'- {stamp} · {note}\n' + v
open(p, 'w', encoding='utf-8').write(open(doc, encoding='utf-8').read().rstrip('\n') + '\n\n' + v)
PY
rm -f "$Z"; (cd "$W/rp" && zip -qr -X "$Z" pack.mcmeta README.md LICENSE_talk_font.txt assets); unzip -tq "$Z"; diff -rq "$O" "$W/rp" | sed "s#$W/##; s#$O#(이전)#" || true; ls -la "$Z"
