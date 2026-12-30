# 라이덴의 모델 (`tools/raiden/`)

새 보스 라이덴의 모델이다(사용자 12-25). 1페이즈(본체와 창) · 2페이즈(번개 갑주) · 3페이즈(큰 칼 한 자루와 다섯 손) 모두 동작까지 있어 싸움(`boss/raiden/`)과 이야기의 장면에서 쓴다.
컨셉만 전 맵(`roguelike/`)의 라이덴에서 가져왔고, 모델 · 그림 · 뼈대는 모두 여기서 새로 만든다. 본체는 홍련과 같은 방식이다: 마인크래프트 스킨(64 × 64)을 입힌 몸 상자에 관절을 넣고, 그 위에는 장식만 단다(사용자 12-25: 「그냥 홍련처럼 마인크래프트 스킨에 관절만 만들어서 넣은 다음 장식만 다는게 좋을듯」). 페이즈의 설계와 패턴의 구상은 `tools/dev/plan/raiden/design.md`.

## 만들기 · 보기

```bash
node tools/raiden/build_raiden.mjs --datapack . --resourcepack <풀어 둔 리소스팩의 사본>
```

- 리소스팩: 모델 `models/item/raiden/p{1,2,3}/*` · 아이템 `items/raiden/p{1,2,3}/*` · 그림 `textures/raiden/p{1,2,3}.png` · 아이템 그림 목록(`atlases/items.json`)의 항목 · 셰이더 조각 `shaders/include/raiden.glsl`.
- 데이터팩: `raiden/**`(모델만 세우고 치우는 함수와 숨 쉬는 동작). 손으로 고치지 않는다.
- 싸우는 라이덴의 몸은 다른 생성기다. 1페이즈의 동작(`boss/raiden/rig/**`)은 `node tools/build_raiden_rig.mjs --datapack . [--resourcepack <리소스팩의 사본>]`, 갑주를 입은 2페이즈의 동작(`boss/raiden/rig2/**`, 갑주가 벗겨지는 장면까지)은 `node tools/build_raiden_rig2.mjs`, 3페이즈의 동작(`boss/raiden/rig3/**`)은 `node tools/build_raiden_rig3.mjs` 이고 옵션은 같다. `--resourcepack` 을 주면 그 페이즈의 모델과 날 · 손에 도는 번개도 다시 만든다.
- 순간이동할 때 남는 허물도 따로 만든다: `node tools/build_raiden_ghost.mjs` · `node tools/build_raiden_ghost2.mjs` · `node tools/build_raiden_ghost3.mjs`(옵션은 같다). 클립에서 자세를 읽으므로 그 페이즈의 리그 다음에 돌린다.
- 리소스팩을 묶을 때는 `tools/dev/rp_release.sh` 가 이 일곱 생성기를 모두 부른다.
- 게임에서 보기: `/function rlk:raiden/show {phase:1}` · `{phase:2}` · `{phase:3}`, 치우기는 `/function rlk:raiden/hide`(README 11.11).
- 1페이즈의 동작 하나를 그림으로: `node tools/raiden/viewer/clip.mjs step <나올 png>`(칸마다 틱; 옵션은 파일의 머리말). 규칙에 맞는지 보기: `node tools/raiden/raiden_clips.mjs --check [이름…]`(팔의 길이 · 발 · 몸을 지나는 창).
- 2페이즈의 동작 하나를 그림으로: `node tools/raiden/viewer/clip2.mjs p2_drum1 <나올 png>`(`--cam fight` 는 싸울 때 보이는 화면이다). 규칙에 맞는지 보기: `node tools/raiden/raiden2_clips.mjs --check [이름…]`(날과 손이 지나는 자리 · 북채 · 화면 안).
- 3페이즈의 동작 하나를 그림으로: `node tools/raiden/viewer/clip3.mjs p3_pass <나올 png>`(`--cam fight` 는 싸울 때 보이는 화면이다). 규칙에 맞는지 보기: `node tools/raiden/raiden3_clips.mjs --check [이름…]`(칼을 넘겨받는 손 · 팔이 닿는 거리 · 베기 전의 준비 · 화면 안).
- 게임 없이 2 · 3페이즈를 보기: 아래 두 줄이 돌려 볼 수 있는 화면 한 장(`raiden.html`)을 만든다. 게임의 셰이더 조각을 그대로 쓴다.

```bash
node tools/raiden/build_raiden.mjs --resourcepack <임시 폴더> --bundle <임시 폴더>/raiden
```

```bash
node tools/raiden/viewer/mkpage.mjs <임시 폴더>/raiden raiden.html
```

## 파일

| 파일 | 몫 |
|---|---|
| `build_raiden.mjs` | 생성기: 부품을 모아 모델 · 그림 · 함수를 쓴다. `--phase 1` 은 그 페이즈의 모델만 |
| `raiden_parts.mjs` | 페이즈마다 어느 모듈이 드는지, 그 모양을 한데 모으기 |
| `raiden_kit.mjs` | 모양을 만드는 도구(상자 · 네모가 아닌 판 · 관)와 굽기. 면 하나가 모델의 요소 하나이고, 요소마다 자유 회전을 쓴다(26.3) |
| `mats.mjs` | 색(`PAL`)과 여러 모듈이 함께 쓰는 칠(금 · 민무늬 · 색 섞기 · 얼룩). 옻칠 · 끈 · 무늬의 칠은 부품의 모듈마다 있다 |
| `raiden.glsl` | 아이템 셰이더가 읽는 조각: 텍셀의 낮은 비트에서 재질과 기울기를 읽어 옻과 금의 윤을 그린다. 화면의 픽셀 하나를 네 곳에서 따로 비추어 섞어, 멀리서도 무늬가 부서지지 않는다. 이 모델의 표시는 틴트의 초록 253 · 파랑 254 다(`tools/scarlet_item.vsh`) |
| `raiden_rig.mjs` | 모델만 세워 볼 때의 2 · 3페이즈: 부품이 서는 자리와 각도(`P2` · `P3`), 숨 쉬는 동작(한 바퀴 120틱; 2페이즈의 원판은 세 바퀴에 한 번 돈다). 몸의 마디 길이(`SK`)는 1페이즈도, `P2` · `P3` 는 싸우는 2 · 3페이즈도 쓴다 |
| `raiden_pose.mjs` | 1페이즈의 뼈대: 자세를 말로 적은 것(발 · 골반 · 가슴 · 창)에서 부품 15개의 자리를 푼다. 손은 창 위의 자리를 찾아가고 팔다리는 늘어나지 않는다 |
| `raiden_clips.mjs` | 1페이즈의 동작(클립)을 모으고 검사한다. 이름 · 길이 · 타격의 틱은 `tools/mboss_raiden/api.py` 에서 온다. 클립을 쓰는 법은 머리말에 있다 |
| `clips/*.mjs` | 클립의 원본: `base`(서기 · 걷기 · 달리기 · 물러나기) · `step` `back` `long` `wheel` `fall` `ankle` `drag` `block`(패턴) · `react`(튕김 · 끊김) · `down`(넘어짐 · 그로기 · 무릎 꿇기) · `op_a` `op_e` `op_c1` `op_c2`(이야기의 장면) |
| `raiden2_pose.mjs` | 2페이즈의 뼈대: 말로 적은 자세(갑주의 기울기 · 거인의 주먹과 날이 가리키는 쪽 · 가는 팔 셋 · 큰 두 손)에서 부품 31개의 자리를 푼다 |
| `raiden2_clips.mjs` | 2페이즈의 동작 스물을 모으고 검사한다. 이름 · 길이 · 타격의 틱은 `tools/mboss_raiden/api2.py` 에서 온다. 클립을 쓰는 법은 머리말에 있다 |
| `clips2/*.mjs` | 그 클립의 원본. 파일 하나에 클립 하나다. 무엇을 하는 동작인지는 `tools/dev/plan/raiden/motion2.md`. `p2_out` 은 갑주가 벗겨지는 장면이다 |
| `raiden3_pose.mjs` | 3페이즈의 뼈대: 말로 적은 자세(몸 · 원판 · 칼이 지나는 길 · 칼을 쥔 손)에서 부품 29개의 자리를 푼다. 칼이 먼저 정해지고 손이 자루의 자리를 찾아간다 |
| `raiden3_clips.mjs` | 3페이즈의 동작 마흔아홉을 모으고 검사한다. 이름 · 길이 · 타격의 틱과 베는 손은 `tools/mboss_raiden/api3.py` 에서 온다. 클립을 쓰는 법은 머리말에 있다 |
| `clips3/*.mjs` | 그 클립의 원본. 무엇을 하는 동작인지는 `tools/dev/plan/raiden/motion3.md` |
| `raiden_rift3.mjs` | 3페이즈: 플레이어 곁의 소용돌이에서 나와 베는 검은 팔 다섯과, 곧게 찌르는 창 셋(홍련이 막는 것은 중간에 멎는다)의 움직임. 라이덴의 검은 손이 제 소용돌이에 찔러 넣는 창(언제부터 언제까지 손에 있는지)도 여기에 있다. 클립이 아니라 소용돌이마다 제 시계로 간다 |
| `raiden_out3.mjs` | 갑주가 벗겨지는 장면의 끝: 갈라지는 큰 손 뒤에서 원판과 검은 팔이 제자리로 커지는 길. 마지막 자세가 `p3_ready` 의 첫 자세다 |
| `raiden_volt.mjs` · `raiden2_volt.mjs` · `raiden_volt3.mjs` | 날과 손에 도는 번개의 모델과 그림: 1페이즈의 창, 2페이즈의 언월도와 큰 두 손, 3페이즈의 큰 칼과 다음에 벨 손 |
| `raiden_skin.mjs` | 본체: 스킨 한 장을 몸 상자 11개(머리 · 몸통 · 골반 · 두 마디 팔 · 두 마디 다리)와 겉층으로 나눈다. 1칸에 16텍셀, 가는 팔(3픽셀), 크기는 플레이어와 같다 |
| `skin.png` | 본체의 스킨: 사용자가 준 전 맵의 라이덴 스킨 그대로다(사용자 12-25: 「전 맵 스킨 그대로」). 두 페이즈가 같은 스킨을 입는다. 표준 마인크래프트 스킨 파일이라 다른 것으로 바꿔 넣고 생성기만 다시 돌리면 된다. `--skin <png>` 는 파일을 바꾸지 않고 다른 스킨을 입혀 볼 때 쓴다 |
| `raiden_wear.mjs` | 몸에 다는 장식의 모양: 땋은 머리 · 비녀 · 허리 매듭과 끈 · 이마의 뿔 · 짧은 어깨 드림 |
| `raiden_p1_body.mjs` · `raiden_spear.mjs` | 1페이즈: 본체의 장식(땋은 머리 · 비녀 · 매듭과 끈; 갑주는 없다) · 창(3.2칸) |
| `raiden_blade.mjs` | 언월도의 날이자 3페이즈의 큰 칼의 날. 두 페이즈가 같은 것을 쓰고, 1페이즈의 창도 같은 쇠를 짧게 쓴다 |
| `raiden_p2_*.mjs` | 2페이즈: `arm` 어깨 갑주와 거인의 팔 · `glaive` 언월도 · `arms` 가는 팔 셋 · `hands` 큰 두 손 · `halo` 고리와 원판과 북 · `body` 본체의 장식 · `out` 벗겨지는 갑주(부러진 언월도 · 오므린 손 · 잘린 조각) |
| `raiden_p3_*.mjs` | 3페이즈: `body` 본체의 장식 · `disc` 갈라진 원판과 팔걸이 · `arms` 검은 팔 셋 · `blade` 큰 칼 |
| `raiden_show.mjs` | `raiden/**` 함수 |
| `viewer/` | 게임 없이 보는 화면(`mkpage.mjs` · `page.html`), 그림(`snap.mjs`), 클립을 틱마다 그린 그림(1페이즈 `clip.mjs` · 2페이즈 `clip2.mjs` · 3페이즈 `clip3.mjs`), 부품끼리 뚫고 지나가는 곳 찾기(`hit.mjs`), 이들이 함께 쓰는 것(`gl.js` · `bake.mjs` · `atlas.mjs` · `pack.mjs`) |

## 모델을 고칠 때

- 부품의 자리표: +X = 라이덴의 왼쪽, +Y = 위, +Z = 앞(팔다리는 관절에서 -Y 로 내려간다). 단위는 칸. 자리와 각도는 싸우는 동작이면 클립에서, 모델만 세워 볼 때면 `raiden_rig.mjs` 에서 정한다.
- 1페이즈의 클립이나 창 · 본체를 고쳤으면 `tools/build_raiden_rig.mjs` → `tools/build_raiden_fx.py` → `tools/build_mboss_raiden.py` 의 차례로 다시 만든다(README 6절). 클립의 타격 틱은 `tools/mboss_raiden/api.py` 와 같아야 한다: 다르면 리그의 생성기가 멈춘다.
- 2페이즈의 클립이나 갑주를 고쳤으면 `tools/build_raiden_rig2.mjs` → `tools/build_raiden_ghost2.mjs` → `tools/build_raiden_fx.py` → `tools/build_mboss_raiden.py` 의 차례다. 틱의 표는 `tools/mboss_raiden/api2.py` 다.
- 3페이즈의 클립이나 부품을 고쳤으면 `tools/build_raiden_rig3.mjs` → `tools/build_raiden_ghost3.mjs` → `tools/build_raiden_fx.py` → `tools/build_mboss_raiden.py` 의 차례다. 틱의 표는 `tools/mboss_raiden/api3.py` 다. `p3_ready` 의 첫 자세나 원판 · 검은 팔의 모양을 고쳤으면 그 앞에 `tools/build_raiden_rig2.mjs` 도 돌린다(갑주가 벗겨지는 장면이 그 자세로 끝난다).
- 아이템 그림을 모두 담는 한 장(아틀라스)은 4096 × 4096 을 넘지 않아야 한다. 그림을 더하거나 키웠으면 `python3 -I tools/dev/atlas_px.py <리소스팩의 사본>` 으로 본다. 넘치면 큰 그림의 너비를 바꾼다: 페이즈의 그림은 `build_raiden.mjs` 의 `width`, 3페이즈의 허물은 `build_raiden_ghost3.mjs` 의 `WIDE`.
- 면은 한쪽에서만 보인다. 두 면을 한 평면에 겹치지 않는다(0.004칸 이상 띄운다). 네모가 아닌 면은 텍셀 단위로 잘려 계단이 지므로, 보이는 모서리를 따라 텍셀을 놓거나 네모 면으로 둘러싼다.
- 본체에는 옷이나 갑주를 모양으로 덧붙이지 않는다. 옷은 스킨에 있고, 모양으로 만드는 것은 장식뿐이다. `skin.png` 는 고치지 않는다.
- 본체는 1칸에 16텍셀(스킨 그대로). 본체에 다는 장식은 32텍셀, 그 밖의 부품은 48텍셀이 기본이고 칼날과 작은 장식은 64다. 네모가 아닌 면은 계단이 보이지 않게 그보다 잘게 자른다(8배까지).
- 삼태극 문양은 30텍셀보다 작게 그리지 않는다. 금은 원판 말고는 부품 묶음의 테두리에만 쓴다. 빛나는 선은 쓰지 않는다.
- 고친 뒤에는 `node tools/raiden/viewer/hit.mjs 2`(또는 `3`)로 뚫고 지나가는 곳을 보고, 멀리(10칸)와 가까이(2칸)에서 그림으로 확인한다.
