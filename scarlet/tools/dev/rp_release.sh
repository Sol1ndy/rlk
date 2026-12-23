#!/bin/bash
# rp_release.sh <풀어 둔 이전 리소스팩> <도장, 예: 12-23> <한 줄 설명> <나올 zip> — 이전 리소스팩의 사본에 이 팩의 생성기(build_player_rig.mjs · build_scarlet_rig.mjs · build_mboss_hr_fx.py ·
# build_player_hud.py · build_skill_fx.py)가 만드는 모델 · 텍스처 · 글꼴 · 셰이더를 덮어쓰고, 도장(pack.mcmeta) · 버전 기록(README.md)을 올려 zip 으로 묶는다. 이전 폴더는 그대로 둔다. 바뀐 파일 목록을 찍는다.
set -e; [ $# = 4 ] || { sed -n 2,3p "$0"; exit 1; }
H=$(cd "$(dirname "$0")/../.." && pwd); W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; Z=$(realpath -m "$4"); O=$(realpath "$1")
cp -r "$O" "$W/rp"; node "$H/tools/build_player_rig.mjs" --datapack "$H" --resourcepack "$W/rp"
# (홍련의 몸 모델: 함수와 궤적 표는 임시 폴더로 나가고 리소스팩의 모델 · 그림만 남는다)
node "$H/tools/build_scarlet_rig.mjs" --resourcepack "$W/rp" --datapack "$W/rig" --only idle | tail -1
python3 "$H/tools/build_mboss_hr_fx.py" --datapack "$H" --resourcepack "$W/rp"
python3 "$H/tools/build_player_hud.py" --datapack "$H" --resourcepack "$W/rp"
# (베타 스킬 이펙트의 글꼴 rlk:skfx 와 그 그림: numpy 가 있어야 한다)
python3 "$H/tools/build_skill_fx.py" --resourcepack "$W/rp"
python3 - "$W/rp" "$2" "$3" <<'PY'
import re, sys
rp, stamp, note = sys.argv[1:]
p = rp + '/pack.mcmeta'; t = open(p, encoding='utf-8').read(); t, n = re.subn(r'빌드 \d+-\d+\w*', '빌드 ' + stamp, t); assert n == 1, 'pack.mcmeta 에 도장이 없음'; open(p, 'w', encoding='utf-8').write(t)
p = rp + '/README.md'; t = open(p, encoding='utf-8').read(); m = re.search(r'^- \d+-\d+\w* · ', t, re.M); assert m, 'README.md 에 버전 기록이 없음'
if not t[m.start():].startswith(f'- {stamp} · '): open(p, 'w', encoding='utf-8').write(t[:m.start()] + f'- {stamp} · {note}\n' + t[m.start():])
PY
rm -f "$Z"; (cd "$W/rp" && zip -qr -X "$Z" pack.mcmeta README.md assets); unzip -tq "$Z"; diff -rq "$O" "$W/rp" | sed "s#$W/##; s#$O#(이전)#" || true; ls -la "$Z"
