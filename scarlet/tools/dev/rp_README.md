# 라이덴과 홍련의 리소스팩

마인크래프트 Java **26.3** 클라이언트용이다(`pack.mcmeta`: `min_format` 97, `max_format` [97, 1]). 데이터팩 `scarlet`(네임스페이스 `rlk`, 저장소의 폴더 `scarlet/`)과 짝이다.
게임은 이 글을 읽지 않는다. 원본은 저장소의 `scarlet/tools/dev/rp_README.md` 이고, `scarlet/tools/dev/rp_release.sh` 가 아래에 버전 기록을 이어 붙여 zip 에 넣는다.

- **데이터팩과 같은 날짜의 것을 쓴다.** 이 팩의 날짜는 리소스 팩 화면의 설명 줄 끝에, 데이터팩의 날짜는 `/data get storage rlk:config build` 에 있다. 데이터팩의 판 기록(`README.md` 12.3)이 어느 리소스팩이 필요한지 적는다.
- 소리 파일은 없다. 모든 소리는 데이터팩이 바닐라의 소리로 낸다.
- 큰 게임 `roguelike/` 의 리소스팩에서 갈라져 나왔다. 이 게임이 쓰지 않는 파일(다른 보스 · 몹 · 캐릭터 · 미니맵)은 12-23e 부터 없다: 새 판을 낼 때마다 `rp_trim.py` 가 지운다(1절). 그 게임의 월드에는 이 팩이 아니라 그 게임의 zip(12-13c)을 쓴다.

## 1. 저장소에 없다

리소스팩은 git 에 없고, 마지막으로 보낸 zip 이 정본이다. 새 판은 그 zip 을 빈 폴더에 풀어 `rp_release.sh` 에 준다. 빈 폴더나 오래된 팩에서 시작하면 안 된다: 생성기는 자기 몫만 다시 만들고, 만드는 도구가 없는 그림은 이전 팩에서 온다.

`rp_release.sh` 는 푼 폴더의 사본에 차례로 한다:
1. 생성기를 돌려 모델 · 그림 · 글꼴 · 셰이더를 덮어쓴다.
2. `rp_trim.py` 가 데이터팩이 쓰지 않는 파일을 지운다. 데이터팩에 적힌 이름에서 시작해 거기에 딸린 것(아이템 정의 → 모델 → 그림, 글꼴 → 글자 그림)만 남긴다. 데이터팩이 부르는 것이 팩에 없으면 멈춘다.
3. `rplint.py` 로 검사하고(4절), `atlas_px.py` 가 아이템 그림을 모두 까는 판이 4096 × 4096 에 드는지 본다. 문제가 있으면 멈춘다.
4. 설명 줄의 날짜와 버전 기록을 쓰고 zip 으로 묶는다.

지운 그림은 다음 판에 돌아오지 않는다. 만드는 도구가 없는 옛 그림이 다시 필요하면 12-23 이나 그 전의 zip 에서 꺼내 이전 팩에 넣고 시작한다(데이터팩이 그 이름을 불러야 남는다).

## 2. 어디에 무엇이 있나 (`assets/`)

| 경로 | 내용 | 만드는 것(`scarlet/tools/`) |
|---|---|---|
| `minecraft/shaders/core/text.{vsh,fsh}` | 화면 아래 구석의 HUD: 표시 색(빨강 254 · 253, 파랑 16 미만)을 단 글을 왼쪽 · 오른쪽 구석으로 옮기고 원래 색으로 그린다. 대사(빨강 252)를 제자리로 옮겨 그림자 · 금빛 이름 · 가는 줄 · 어두운 바탕과 함께 그린다. 컷신 중 관전자 메뉴의 글자를 지운다. 전장의 하늘 카드(빨강 251)는 안개와 세계의 빛을 받지 않게 그린다. 사망 공간의 글은 시선을 돌려도 화면에 멈춰 있고(`room.glsl`), 벽 너머로도 보이는 글(see_through) 가운데 그림자의 빨강이 250 인 것은 가상 마우스 포인터다(`pointer.glsl` · `pointer_paint.glsl`). 스킬 설명에서는 세계의 다른 글이 모두 스킬의 이펙트라 무대의 렌즈로 옮겨 먹빛으로 그린다(`show.glsl` · `show_ink.glsl`) | `build_player_hud.py`(대사의 몫은 `build_dialogue.py` 안에 있다) |
| `minecraft/shaders/core/item.{vsh,fsh}` | 홍련의 빛나는 몸을 한 색으로 칠하고 칼빛을 온 밝기로 그린다. 퍼펙트 닷지의 아바타와 칼은 스킨의 밝기를 그대로 진홍의 농담으로 그리고, 발부터 제 색으로 돌려놓는다(화면 효과 `pdodge` 가 알아보도록 알파에 표식을 남긴다). 사망 공간의 아이템(검은 안감 · 쓰러진 아바타)은 시선을 돌려도 화면에 멈춰 있다(`room.glsl`). 라이덴의 창과 갑주는 텍셀에 적힌 재질과 기울기를 읽어 쇠와 옻과 금의 윤을 그린다(`raiden.glsl`). 흰 방(`studio.glsl`)과 그 방의 스킬 설명(`show.glsl`), 일심정토(`op_surf.glsl`)도 여기서 그린다. 다른 아이템은 바닐라와 똑같다 | `build_scarlet_rig.mjs`(원본 `scarlet_item.{vsh,fsh}`) |
| `rlk/shaders/include/room.glsl` | 사망 공간의 화면을 고정하는 눈: 위의 두 셰이더가 읽는다. 숫자는 데이터팩의 `player/death/**` 와 짝이다(생성기가 견준다) | `build_fade.py` |
| `rlk/shaders/include/raiden.glsl` | 라이덴의 창과 갑주의 윤: `core/item` 이 읽는다. 틴트의 초록 253 · 파랑 254 로 알아본다 | `raiden/build_raiden.mjs`(원본 `raiden/raiden.glsl`) |
| `rlk/shaders/include/op_surf.glsl` | 일심정토에서 보이는 것: 하늘 · 별 · 소용돌이 · 안개 띠 · 물과 거기 비친 몸, 문의 소용돌이, 공중의 균열. `core/item` 이 읽는다. 틴트의 초록 250 으로 알아보고 무엇인지는 파랑이 말한다(표는 `scarlet_item.vsh` 의 머리) | `build_story_surf.py`(원본 `op_surf.glsl`) |
| `rlk/shaders/include/studio.glsl` | 스킨을 고르는 흰 방의 벽과 바닥: `core/item` 이 읽는다 | `build_skin_room.py`(원본 `skin_studio.glsl`) |
| `rlk/shaders/include/{show,show_ink}.glsl` | 스킬 설명: 무대를 보는 긴 렌즈 · 그림자 · 글과 표지(글마다의 자리와 너비의 표) / 이펙트의 먹빛. `core/item` 과 `core/text` 가 읽는다. 숫자는 `settings/room/sk/**` 와 짝이다(생성기가 견준다) | `build_skill_room.py`(원본 `skill_show.glsl` · `skill_ink.glsl`) |
| `rlk/shaders/include/{pointer,pointer_paint}.glsl` | 가상 마우스 포인터: 자리(지금 이 화면의 시선에서) / 그림(켜진 모습으로 넘어가기 · 꽃잎 · 움직일 때의 빛줄기). `core/text` 가 읽는다. 숫자는 `player/ptr/**` · `player/death/ui_draw` 와 짝이다(생성기가 견준다) | `build_fade.py` |
| `minecraft/shaders/core/gui.vsh` | 흰 방(과 사망 공간)에서만 채팅에 남은 줄의 어두운 띠를 그리지 않는다. 다른 곳은 바닐라와 같다. 그 방에서 설정 두 줄의 글을 빼는 것은 `core/text.vsh` 다 | `build_fade.py` |
| `minecraft/shaders/core/position_tex_color.fsh` | 사망 공간에서만 바닐라의 어두운 화면 구석을 뺀다(포인터가 어두워지지 않게). 다른 곳은 바닐라와 같다 | `build_fade.py` |
| `minecraft/shaders/core/particle.fsh` | 렌즈 바로 앞을 지나는 입자(꽃잎 · 재)가 점점이 사라진다. 나머지는 바닐라와 같다 | `build_field_rp.py` |
| `minecraft/shaders/core/terrain.vsh` | 억새의 바람, 렌즈 앞에서 가라앉는 억새, 연못의 물빛 | `build_field_rp.py` |
| `minecraft/shaders/include/oit.glsl` | 바닐라의 파일에 모드 소듐의 몫을 더한 것(소듐의 지형 셰이더도 이 파일을 읽는다): 렌즈 앞에서 성겨지는 억새, 연못의 물빛. 소듐이 없으면 바닐라와 같다 | `build_field_rp.py` |
| `rlk/textures/block/reed_wind_*.png` · `.mcmeta` | 이삭이 바람에 휘는 그림. 소듐에서 보이는 바람이고, 바닐라에서는 `terrain.vsh` 가 같은 그림의 위쪽에 있는 멈춘 이삭을 읽는다 | `build_field_rp.py` |
| `minecraft/blockstates/{pink_petals,bamboo,cherry_leaves,podzol,…}` · `rlk/models/block/reed/**` · `rlk/textures/block/**` | 전장의 블록: 은빛 · 붉은 억새(`pink_petals`), 검은 장대(`bamboo[stage=1]`), 두 색의 벚잎, 밤 흙, 비석, 종이 등불 | `build_field_rp.py` |
| `minecraft/blockstates/{mangrove_leaves,purpur_block,blue_stained_glass,dark_prismarine,prismarine_bricks}.json` · `rlk/models/block/door/**` | 일심정토로 통하는 문의 블록: 밤빛 잎(`mangrove_leaves[distance=6]`), 꺼진 종이 등불(`purpur_block`), 딛고 걷는 얇은 물(`blue_stained_glass`), 물 아래의 벽(`dark_prismarine`)과 물가의 바위(`prismarine_bricks`). 맵의 다른 곳에는 없는 블록들이다 | `field_door_rp.py` |
| `minecraft/post_effect/entity_outline.json` | 빛나는 몸의 윤곽선: 몸의 가장자리에 밝은 선, 바깥에 제 색의 번짐 | `build_post_fx.py` |
| `rlk/post_effect/**` · `rlk/shaders/post/**` · `rlk/textures/effect/**` | 화면 전체의 효과: `parry` · `pdodge` · `pdodge2` · `hit` · `hit_big` · `lowhp`(전투), `ult_a` · `ult_b`(공간 참의 깨지는 유리. 그림 `ult_cell.png` 은 칸의 번호와 금 둘레의 빛, `ult_net.png` 은 칸마다의 점과 금의 굵기), `a9_burst` · `a9_far` · `a10_burst` · `cut_veil`(황광 원참 · 황광 낙참 · 황광 난참의 판정), `cs0*`(등장), `cs1_*`(2페이즈 전환), `clash*` · `air_*` · `tilt_*` · `talk_*` · `fade_star`(반격과 엔딩). 목록과 걸고 빼는 곳은 데이터팩 README 3.2절 | `build_post_fx.py`(원본 `post_fx/`) |
| 위와 같은 폴더의 `lens_*` · `last_*` · `play_*` · `op_*` | 렌즈의 흐림, 엔딩 직전의 장면, 싸우는 동안의 색(`play_moon` · `play_red` 는 홍련전, `play_rd` 는 라이덴전)과 이야기의 장면(눈꺼풀 · 지지직 · 번개 · 찢어짐 · 금 · 느린 화면 · 일심정토의 색). 그림 `op_web.png` 은 갈라지는 화면의 금 | `build_post_fx.py`(원본 `post_fx/`) |
| `minecraft/textures/environment/celestial/moon/new_moon.png` | 투명한 그믐달: 전장의 달은 글꼴 `rlk:field` 의 카드 하나뿐이다 | `build_intro_cards.py` |
| `minecraft/textures/gui/sprites/{hud,spectator,boss_bar}/**` | 투명한 바닐라 HUD 그림(핫바 · 경험치 · 하트 · 허기 · 갑옷 · 공기 · 관전자 메뉴 · 흰 보스바) | `build_player_hud.py` · `build_bossbar.py` |
| `minecraft/lang/{en_us,ko_kr}.json` | 비운 글: 탈것 안내, 관전자 메뉴 | `build_player_rig.mjs` · `build_player_hud.py` |
| `minecraft/blockstates/light_blue_stained_glass.json` · `rlk/models/block/op/none.json` | 일심정토의 바닥과 벽: 그림이 없는 유리다(보이는 물과 하늘은 `rlk:op/place`) | `build_story_surf.py` |
| `minecraft/textures/misc/shadow.png` · `.mcmeta` | 몸 아래의 그림자: 가장자리로 옅어지는 부드러운 것 | `build_story_surf.py` |
| `minecraft/textures/misc/enchanted_glint_item.png` | 마법 부여 반짝임을 금빛으로: 퍼펙트 패링 때의 칼 | `build_player_rig.mjs`(`build_player_beat.mjs`) |
| `minecraft/textures/entity/zombie/husk.png` | 투명한 허스크: 홍련의 몸(보이는 것은 리그다) | `build_blank_tex.py` |
| `minecraft/atlases/items.json` | 아이템 그림의 목록. 생성기는 자기 항목을 넣고, 쓰지 않는 항목은 `rp_trim.py` 가 뺀다 | 모두 |
| `rlk/{items,models/item,textures}/player_motion/**` | 플레이어 아바타와 컷신 배우의 몸(머리에 검 모양 비녀, 이브는 포니테일 세 마디 `hair1` ~ `hair3`), 통째의 모습 `figure`(흰 방), 칼 | `build_player_rig.mjs` |
| `rlk/{items,models/item,textures}/dodge/**` | 퍼펙트 닷지 때 몸에서 터져 떠 있는 줄기 · 찢긴 조각 · 실 · 불티 | `build_combat_fx.py`(`combat_fx_debris.py`) |
| `rlk/{items,models/item,textures}/mboss/scarlet/**` | 홍련의 몸 · 모자 · 칼 · 소품 | `build_scarlet_rig.mjs` |
| `rlk/{items,models/item,textures}/mboss/hr_kit/**` | 홍련의 이펙트 | `build_mboss_hr_fx.py` |
| `rlk/{items,models/item,textures}/raiden/**` | 라이덴의 모델: 1페이즈(`p1`: 몸 · 창 · 눈을 감은 얼굴), 갑주를 입은 2페이즈(`p2`: 갑주 · 언월도 · 큰 두 손 · 고리와 북, 그것이 벗겨질 때의 부러진 자루와 갈라진 조각), 3페이즈(`p3`: 몸 · 갈라진 원판 · 검은 세 팔과 손의 세 모양 · 큰 칼 · 잘린 팔). 페이즈마다 그림 한 장. 싸우는 동안 창(`volt`), 언월도 · 큰 손(`volt2`), 큰 칼 · 다음에 벨 손(`volt3`)에 기는 번개 | `raiden/build_raiden.mjs` · `build_raiden_rig.mjs` · `build_raiden_rig2.mjs` · `build_raiden_rig3.mjs` |
| `rlk/{items,models/item,textures}/raiden/ghost/**` | 라이덴이 순간이동할 때 남는 허물: 가로로 자른 몸의 조각(자세마다 하나)과 그 사이의 번개 `seam_*` | `build_raiden_ghost.mjs` |
| `rlk/{items,models/item,textures}/raiden/ghost2/**` | 갑주째 순간이동할 때 남는 허물: 갑주의 큰 조각 여덟과 그 안의 몸(자세마다 하나) | `build_raiden_ghost2.mjs` |
| `rlk/{items,models/item,textures}/raiden/ghost3/**` | 3페이즈의 순간이동에 남는 허물: 가로로 자른 몸의 조각과 큰 칼(자세마다 하나) | `build_raiden_ghost3.mjs` |
| `rlk/{items,models/item,textures}/mboss_rd/**` | 라이덴의 번개: 꽂히는 것 · 막은 자리에서 갈라지는 것 · 번개 창 · 바닥을 달리는 것 · 지나간 길의 가닥 … / 2페이즈의 것: 북의 가죽 위로 튀는 것 · 칼에서 북으로 돌아가는 가닥 · 벼락에 앞선 실 · 퍼지는 고리 … / 3페이즈의 것: 던진 칼 `thrown` · 팔이 나오는 소용돌이 `vortex` · 물에 남는 줄 `slit` 과 거기서 솟는 물 `geyser` · 벗겨지는 갑주의 조각 … | `build_raiden_fx.py`(그림은 `raiden_fx/`) |
| `rlk/{items,models/item,textures}/op/**` | 이야기의 장면: 일심정토를 그리는 상자 `place`, 카드 `gate`(문의 소용돌이) · `rift`(균열), 물에 비친 몸 `mirror` · `mirror_leg` / 검기 `fx/wave` · 갈라진 반쪽 `fx/half_l` `fx/half_r` · 창이 긋는 초승달 `fx/sweep` | `build_story_surf.py` / `build_story_fx.py`(`op_fx/`) |
| `rlk/{items,models/item,textures}/door/**` | 일심정토로 통하는 문: 도리이 `torii` 와 물에 비친 것 `torii_m`, 물을 건너는 돌 `stones`, 바위 · 초 · 돌집 · 꽃 · 덤불 · 꽃잎, 뒤의 길의 판석 `road_a` `road_b`. 도리이 · 돌 · 바위는 그림이 여러 장이다: 소용돌이의 빛이 걷히는 차례 | `field_door_rp.py` |
| `rlk/{items,models/item,textures}/mboss/bf_kit/cres_cyan.*` | 플레이어 평타의 칼빛 | 없음(이전 팩에서 온다) |
| `rlk/items/empty.json` · `rlk/items/h/iron_sword.json` | 손에 든 아이템: 보이지 않는 채움 무기, 3인칭과 핫바와 바닥에서 보이지 않는 무기 | 없음(이전 팩에서 온다) |
| `rlk/textures/skin/{rapi,2b,eve,blank}.png` | 아바타와 컷신 배우의 스킨, 보이지 않는 마네킹의 스킨 | `build_player_rig.mjs` · `build_blank_tex.py` |
| `rlk/items/fade/room.json` 과 그 모델 · 그림 | 사망 공간의 검은 안감 | `build_fade.py` |
| `rlk/items/skin/room.json` · `rlk/models/item/skin/*` · `rlk/textures/item/skin/room.png` | 스킨을 고르는 흰 방의 안감(이름의 그림이 들어 있다)과 스킨 아래의 그림자 | `build_skin_room.py` |
| `rlk/items/skill/{signs,shadow}.json` 과 그 모델 · `rlk/textures/item/skill/signs.png` | 스킬 설명의 글과 표지를 그릴 판(그림의 빨강 · 초록 · 파랑이 저마다 다른 글을 담는다), 바닥의 그림자 | `build_skill_room.py` |
| `minecraft/sounds.json` | 비운 소리 하나(`block.stone.hit`): 흰 방에서 스킨을 잡고 있는 동안 클라이언트가 내는 소리 | `build_skin_room.py` |

## 3. 글꼴 (`rlk/font/*.json`)

글자는 게임의 기본 글꼴로 그린다(대사만 제 글꼴이 있다). 아래는 그림을 글자처럼 띄우는 글꼴이고, 이 게임이 쓰는 것만 적었다.

| 글꼴 | 쓰는 곳 | 만드는 것 |
|---|---|---|
| `rlk:hud` | 조준점 | 없음(이전 팩에서 온다) |
| `rlk:sk` | 왼쪽 아래의 게이지(BU · BE · HP, 오버 드라이브의 남은 시간), 오른쪽 아래의 스킬 칸(베타 · 버스트) | `build_player_hud.py` |
| `rlk:talk` · `rlk:talk_n` | 대사(홍련전 · 이야기의 장면 · 길에서 가르치는 줄) · 그 위의 이름. 글자는 `rlk/font/talk.ttf`(Noto Sans KR SemiBold 에서 쓰는 글자만; 라이선스는 팩 맨 위의 `LICENSE_talk_font.txt`: 지우지 않는다), 이름 옆의 연꽃(홍련)과 마름모(그 밖의 사람) · 줄 아래의 SPACE 자판은 그림 | `build_dialogue.py` |
| `rlk:skip` | 컷신의 건너뛰기 표시. 글자는 하나(SPACE 라는 말의 그림)이고 보스바의 이름으로 온다. `core/text` 가 그 글자(빨강 249)를 화면 오른쪽 위로 옮겨 막대와 원을 함께 그린다: 초록 = 움직임이 시작한 틱, 파랑 = 상태(값의 표는 `build_skip.py` 의 맨 위) | `build_skip.py`(셰이더의 몫도 그 안에 있고 `build_player_hud.py` 가 끼워 넣는다) |
| `rlk:skfx` | 베타 · 버스트 스킬 · 슈퍼아머 · 넉다운의 이펙트 | `build_skill_fx.py` |
| `rlk:cb` | 패링의 이펙트, 막을 수 없는 공격의 예고(U+EE20 부터) | `build_combat_fx.py`(그림은 `combat_fx_paint.py`) |
| `rlk:bossbar` · `rlk:bal` | 보스의 체력바와 그 아래의 게이지 · 균형치 마름모(플레이어의 HUD 와 같은 네모, 같은 색 표) | `build_bossbar.py` · `build_balance.py` |
| `rlk:mboss_hr` | 홍련의 화면 덮개(검정 · 흰빛 · 금빛 …)와 이펙트의 큰 그림. U+EC40 부터 함께 쓰는 것(바닥 빛 · 섬광 · 빛실 · 가루), 그 뒤로 공격의 묶음마다 32자리: U+EC60 공간 참, U+EC80 황광 원참 · 황광 낙참 · 청광 돌파, U+ECA0 황광 섬월 · 황광 난참, U+ECC0 회전 월륜 · 돌진 삼월참 · 자광 십자참 · 낙월 사선, U+ECE0 분신의 연참 · 자영 포박 | `build_mboss_hr_fx.py`(큰 그림은 `mboss_hr_fx_glyph.py` 와 묶음의 차례대로 `mboss_hr_fx_glyph_{ult,yellow,cut,moon,ghost}.py`) |
| `rlk:mboss_rd` | 라이덴의 창이 지나간 자리 · 물결과 튀는 물 | `build_raiden_fx.py`(놓는 일은 `mboss_raiden/trail.py`) |
| `rlk:mboss_rd_p2` | 언월도와 큰 손이 지나간 자리 | `build_raiden_fx.py`(그림은 `raiden_fx/p2.py`, 놓는 일은 `mboss_raiden/trail2.py`) |
| `rlk:mboss_rd_p3` | 큰 칼과 빈 손바닥이 지나간 자리 | `build_raiden_fx.py`(그림은 `raiden_fx/p3.py`, 놓는 일은 `mboss_raiden/trail3.py`) |
| `rlk:op` | 이야기의 장면의 효과: 번개 · 물 · 흙먼지 · 연기 · 먼 산의 빛 … | `build_story_fx.py`(그림은 `op_fx/`) |
| `rlk:field` | 전장의 하늘 카드: 달 · 달무리 · 비석의 무늬 · 안개 · 구름 · 폐허 · 빛무리(붉은 그림은 +0x10) | `build_field_rp.py`(표는 `field_cards.py`) |
| `rlk:door` | 일심정토로 통하는 문 앞의 낮은 안개 둘과 소용돌이가 공중에 내는 빛(U+E920 부터 셋) | `field_door_rp.py` |
| `rlk:phase` | 2페이즈 전환 컷신의 그림 | `build_post_fx.py`(그림은 `post_fx/phase.py`) |
| `rlk:intro` | 등장 컷신의 카드: 억새 · 대나무 · 바위 · 벚가지 · 꽃잎 · 안개 · 빛 (U+E200 부터 26장, 가로세로 129 ~ 256 px: 글꼴의 한 쪽을 혼자 써야 부른 차례대로 그려진다) | `build_intro_cards.py`(표는 `mboss_scarlet/intro_set.py`) |
| `rlk:fade` | 사망 연출의 암전 | `build_fade.py` |
| `rlk:death` | 가상 마우스 포인터: 한 칸(250 × 250 px)에 똑바로 선 그림 셋(보통 칼날 · 켜진 칼날 · 벌어진 꽃잎). 셰이더가 기울이고 섞는다 | `build_fade.py`(그림은 `pointer_paint.py`) |

## 4. 규칙

- 경로와 id 는 소문자 `[a-z0-9_.-/]` 만 쓴다. 하나만 어겨도 클라이언트가 아틀라스나 모델 묶음 전체를 버린다.
- 글꼴 그림의 칸은 256 × 256 px 이하, `ascent` ≤ `height`. 넘으면 그 글자만 네모 상자로 나온다.
- 코어 셰이더가 컴파일되지 않으면 클라이언트가 리소스팩을 통째로 버린다(보라 · 검정 그림). 고친 뒤에는 진짜 클라이언트로 켜서 로그의 `Couldn't compile` 을 본다(`scarlet/tools/dev/client/`).
- 화면 효과(`post_effect`)의 `inputs` 의 차례는 셰이더의 `SamplerInfo` 에 적은 vec2 의 차례와 같아야 한다. 다르면 화면의 크기가 뒤바뀐다.
- 가장자리가 부드러운 글자 카드(text_display)는 `text_opacity:-2b` 로 둔다. 255(기본값)이고 배경이 없으면 단단한 물체처럼 깊이를 남겨, 거의 비치는 점까지 뒤에 있는 것을 지운다. 불투명도 0.1 밑의 점은 셰이더가 버린다.
- 글꼴 그림의 마지막 열이 비면 글자의 너비가 줄어 가운데가 어긋난다: 그 열에 알파 1 의 점을 찍는다.
- 모드 소듐은 `core/terrain.vsh` 를 읽지 않는다. 그 몫은 2절의 `oit.glsl` 과 `reed_wind_*` 가 한다. 소듐의 파일(`assets/sodium/**`)을 고쳐 넣지 않는다: 소듐이 판을 올리면 지형이 통째로 깨진다.
- `pack.mcmeta` 의 `sodium` 칸에 적은 파일은 소듐의 비호환 알림에서 빠진다. 지형 셰이더(`core/terrain.*` · `core/rendertype_*` 의 블록 것)나 `include/light.glsl` · `fog.glsl` 을 새로 덮어쓰면 거기에도 적는다
  (`build_field_rp.py` 의 `main`).
- 억새의 그림은 텍셀의 색에 표식을 지닌다(`build_field_rp.py` 의 `MARK`: 한 채널이 4 넘게 바뀌지 않는다). 비치는 곳이 있는 다른 블록 그림에 같은 색이 있으면 소듐에서 그 점이 눈앞에서 사라지므로, 생성기가 돌 때마다
  이 팩의 그림을 살피고 있으면 멈춘다.
- 셰이더 모드(Iris 등)를 켜면 코어 셰이더 덮어쓰기와 화면 효과가 듣지 않을 수 있다: 억새가 흔들리지 않고, 빛나는 몸에 게임의 명암이 섞이고, 화면 효과가 없다. 놀 수는 있다.
- 묶기 전에 `python3 scarlet/tools/dev/rplint.py <풀어 둔 팩>` 이 0 을 내야 한다(`rp_release.sh` 가 돌린다).
- 바닐라의 파일을 새로 덮어쓰면(`assets/minecraft/**`) `rp_trim.py` 의 표 `VANILLA` 에 까닭과 함께 적는다. 표에 없는 것이 있으면 `rp_trim.py` 가 멈춘다.
- 모델 · 그림 · 글꼴의 이름은 데이터팩에 온전히 적는다. 매크로로 이름을 조립해야 하면 앞부분은 적어 둔다(`rlk:mboss/hr_kit/$(kind)`): `rp_trim.py` 가 부르는 곳에서 값을 찾고, 찾지 못하면 그 폴더를 통째로 남긴다.

## 5. 버전 기록 (최신이 위, 데이터팩의 날짜와 같다)

