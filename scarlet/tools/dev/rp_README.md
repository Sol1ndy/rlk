# 홍련 단독 전투 리소스팩

마인크래프트 Java **26.3** 클라이언트용이다(`pack.mcmeta`: `min_format` 97, `max_format` [97, 1]). 데이터팩 `scarlet`(네임스페이스 `rlk`, 저장소 https://github.com/Sol1ndy/rlk 의 폴더 `scarlet/`)과 짝이다.
게임은 이 글을 읽지 않는다. 원본은 저장소의 `scarlet/tools/dev/rp_README.md` 이고, `scarlet/tools/dev/rp_release.sh` 가 아래에 버전 기록을 이어 붙여 zip 에 넣는다.

- **데이터팩과 같은 날짜의 것을 쓴다.** 이 팩의 날짜는 리소스 팩 화면의 설명 줄 끝에, 데이터팩의 날짜는 `/data get storage rlk:config build` 에 있다. 데이터팩의 판 기록(`README.md` 12.3)이 어느 리소스팩이 필요한지 적는다.
- 소리 파일은 없다(`assets/rlk/sounds.json` 은 `{}`). 모든 소리는 데이터팩이 바닐라의 소리로 낸다.
- 큰 게임 `roguelike/` 의 리소스팩에서 갈라져 나왔다. 이 게임이 쓰지 않는 그림(다른 보스 · 몹 · 캐릭터 · 미니맵)도 아직 들어 있고, 보이지 않는다.

## 1. 저장소에 없다

리소스팩은 git 에 없고, 마지막으로 보낸 zip 이 정본이다. 새 판은 그 zip 을 빈 폴더에 풀어 `rp_release.sh` 에 준다. 빈 폴더나 오래된 팩에서 시작하면 안 된다: 생성기는 자기 몫만 다시 만들고, 만드는 도구가 없는 그림은 이전 팩에서 온다.

## 2. 어디에 무엇이 있나 (`assets/`)

| 경로 | 내용 | 만드는 것(`scarlet/tools/`) |
|---|---|---|
| `minecraft/shaders/core/text.{vsh,fsh}` | 화면 아래 구석의 HUD: 표시 색(빨강 254 · 253, 파랑 16 미만)을 단 글을 왼쪽 · 오른쪽 구석으로 옮기고 원래 색으로 그린다. 홍련의 대사(빨강 252)를 제자리로 옮겨 그림자 · 금빛 이름 · 가는 줄 · 어두운 바탕과 함께 그린다. 컷신 중 관전자 메뉴의 글자를 지운다 | `build_player_hud.py`(대사의 몫은 `build_dialogue.py` 안에 있다) |
| `minecraft/textures/gui/sprites/{hud,spectator,boss_bar}/**` | 투명한 바닐라 HUD 그림(핫바 · 경험치 · 하트 · 허기 · 갑옷 · 공기 · 관전자 메뉴 · 흰 보스바) | `build_player_hud.py` · `build_bossbar.py` |
| `minecraft/lang/{en_us,ko_kr}.json` | 비운 글: 탈것 안내, 관전자 메뉴 | `build_player_rig.mjs` · `build_player_hud.py` |
| `minecraft/atlases/items.json` | 아이템 그림의 목록. 생성기마다 자기 항목만 뺐다 넣으므로 순서는 돌린 차례에 따라 바뀐다 | 모두 |
| `rlk/{items,models/item,textures}/player_motion/**` | 플레이어 아바타와 컷신 배우의 몸, 칼 | `build_player_rig.mjs` |
| `rlk/{items,models/item,textures}/mboss/scarlet/**` | 홍련의 몸 · 모자 · 칼 · 소품 | `build_scarlet_rig.mjs` |
| `rlk/{items,models/item,textures}/mboss/hr_kit/**` | 홍련의 이펙트 | `build_mboss_hr_fx.py` |
| `rlk/items/fade/room.json` 과 그 모델 · 그림 | 사망 공간의 검은 안감 | `build_fade.py` |

## 3. 글꼴 (`rlk/font/*.json`)

글자는 게임의 기본 글꼴로 그린다(홍련의 대사만 제 글꼴이 있다). 아래는 그림을 글자처럼 띄우는 글꼴이고, 이 게임이 쓰는 것만 적었다.

| 글꼴 | 쓰는 곳 | 만드는 것 |
|---|---|---|
| `rlk:hud` | 조준점 | 없음(이전 팩에서 온다) |
| `rlk:sk` | 왼쪽 아래의 게이지(BU · BE · HP), 오른쪽 아래의 스킬 칸 | `build_player_hud.py` |
| `rlk:talk` · `rlk:talk_n` | 홍련의 대사 · 그 위의 이름. 글자는 `rlk/font/talk.ttf`(Noto Sans KR SemiBold 에서 쓰는 글자만; 라이선스는 팩 맨 위의 `LICENSE_talk_font.txt`: 지우지 않는다), 연꽃은 그림 | `build_dialogue.py` |
| `rlk:skfx` | 베타 스킬 · 슈퍼아머 · 넉다운의 이펙트 | `build_skill_fx.py` |
| `rlk:cb` | 패링 · 닷지의 이펙트 | `build_combat_fx.py` |
| `rlk:bossbar` · `rlk:bal` | 홍련의 체력바와 궁극기 게이지 · 균형치 마름모 | `build_bossbar.py` · `build_balance.py` |
| `rlk:mboss_hr` | 홍련의 화면 덮개(검정 · 흰빛 · 금빛 · 깨진 유리 …) | `build_mboss_hr_fx.py` |
| `rlk:fade` | 사망 연출의 암전 | `build_fade.py` |

## 4. 규칙

- 경로와 id 는 소문자 `[a-z0-9_.-/]` 만 쓴다. 하나만 어겨도 클라이언트가 아틀라스나 모델 묶음 전체를 버린다.
- 글꼴 그림의 칸은 256 × 256 px 이하, `ascent` ≤ `height`. 넘으면 그 글자만 네모 상자로 나온다.
- 코어 셰이더가 컴파일되지 않으면 클라이언트가 리소스팩을 통째로 버린다(보라 · 검정 그림). 고친 뒤에는 진짜 클라이언트로 켜서 로그의 `Couldn't compile` 을 본다(`scarlet/tools/dev/client/`).
- 묶기 전에 `python3 scarlet/tools/dev/rplint.py <풀어 둔 팩>` 이 0 을 내야 한다.

## 5. 버전 기록 (최신이 위, 데이터팩의 날짜와 같다)

