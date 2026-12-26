# 라이덴 · 홍련 전투 팩 (rlk · `scarlet/`)

`roguelike/` 를 복사해 전투의 뼈대만 남기고, 이야기 하나로 이어지는 두 보스전을 넣은 데이터팩. 마인크래프트 26.3(포맷 121).
오프닝 컷신 → 홍련과 함께 걷는 길 → 일심정토로 통하는 문 → **라이덴 1페이즈**(모듈 `boss/raiden`, 경기장 `rd_plane`) → 문 뒤로 열린 길 → **홍련**(모듈 `boss/scarlet`, 경기장 `hr_field`) → 클리어.
라이덴의 싸움은 지금 1페이즈(체력 100 ~ 60 %)까지다. 2 · 3페이즈는 모델만 있고(11.11절) 싸움은 아직 없다.
네임스페이스는 그대로 `rlk` 다(두 팩을 한 월드에 함께 넣지 않는다). 사용자가 정한 처음의 범위(홍련 한 판)는 `roguelike/tools/dev/plan/split/hr_split.md`.
이 팩은 `roguelike/` 에 기대지 않는다(생성기 · 시험 도구 포함). `roguelike/` 는 이 팩 때문에 바뀌지 않는다.
새 월드에 넣으면 맵(야생 골짜기 + 홍련의 경기장 + 일심정토: `tools/dev/plan/split/map.md`)을 짓고, 흐름(`flow/`, 11절)이 설정 → 오프닝(11.12절) →
공터 Z1 ~ Z4 → 문 앞 → 라이덴전 → 경기장 입구 → 홍련전 → 클리어로 이어 준다. 게임 안의 글자는 대사(이름표 포함)와 사망 화면의 글이다. 그 밖에는 게이지의 BU · BE · HP, 보스의 이름, 몹의 체력, 문 앞의 SPACE, 설정의 글, 맵 짓기의 % 뿐이다: 글을 넣는 자리는 11.4절에 모아 두었다.
플레이어의 기술(베타 스킬 네 개 · 버스트 스킬 네 개 · 에너지 · 넉다운)은 3.1절과 `tools/dev/plan/split/skills.md` 다.
지금 판 · 묶기 · 새 월드에 넣는 법은 12절이다. 이 팩을 고칠 때도 `roguelike/README.md` 0장(사용자 규칙 0-6, 시험 도구 0-8)을 따른다.

## 1. 무엇이 빠졌나

- 원신 전투 요소: 원소 부착 · 원소 반응 · 달 반응 · 공허(`element/`), 캐릭터 7명의 킷(스킬 · 폭발 · 에너지 · 입자 · 생명의 계약)
- 성장 · 재화: 레벨 · 경험치 · 스탯 아이템 · 각인 · 레벨 업 선택 · 상점 · 드롭 · 골드 · 사파이어 → **고정 스탯**(3절)
- 진행: 방 · 런 · 노드 · 균열 · 미니맵 · 로비 · 도감
- 다른 보스 · 중간보스 전부(옛 라이덴도: 지금의 라이덴은 이 팩에서 새로 만든 모듈이다), 1~3챕터 커스텀 몹(`cm/`)
- 홍련 보상 이벤트(화무십일홍 · 월하대작)와 그 후일담(`seq/event`, `ev/*`, 대사 24 · 25, 시험 90~92): **지웠다**. 엔딩은 마지막 자세(H)에서
  검게 닫히고, 그 아래에서 플레이어의 시점으로 돌아간 뒤 검은 화면이 걷힌다(`api.END_TAIL` · `END_BLACK`: H-8 부터 1.5초에 걸쳐 어두워져 H+22 에 다 덮이고, 2.5초 동안 완전히 검다가, H+72 부터 1.8초에 걸쳐 걷힘. 해제는 그 아래 H+34. 레지스트리 `death` 1454).
  그다음 흐름 훅 `rlk:flow/on_clear`. 보상 훅(`rwHook`)은 없다. 그 장면만 쓰던 홍련과 배우의 동작, 효과 킷의 프리셋과 소리도 없다.
- 던전 균열의 흔적: CS0 첫 장면의 「닫히는 균열」은 지웠다(효과 킷의 `arrive_rift` 와 그 그림도). 사망 공간의 「각성」 버튼(사파이어
  부활 자리)과 연출 카메라 해제 때의 「사파이어 +」 줄은 지웠다
- 홍련 안의 원신 접점(생성기 `tools/mboss_scarlet/*` 에서 고침):
  - 타격 원소(번개)는 물리 0 이 되었다. 저항 `{"*":10}` 은 없앴다.
  - A6 발동 훅 `#a6q` 은 남았지만 아무도 켜지 않는다.
  - 균형치는 퍼펙트 패링과 베타 스킬 「쿼드러플렛」이 한 칸씩, 버스트 스킬 「라이징 브레이크」가 두 칸 깎는다(폭발 · 반응 몫 없음). `bal/hit` 은 그대로 부를 수 있다.
  - 퍼펙트 패링 보상(스킬 쿨 −1초)은 훅 `rlk:player/def/hook/pp_reward` 가 되었다. 지금은 베타 에너지를 준다(3.1절).

그 위에 새로 만든 것은 이야기의 장면 다섯(`story/`, 11.12절)과 함께 걷는 홍련(`flow/cp/`), 일심정토(경기장 `rd_plane`)와 그리로 통하는 문(`field/door/`), 라이덴의 싸움이다. 라이덴의 싸움에서

- 있는 것: **1페이즈(체력 100 ~ 60 %)**. 본체가 창 하나로 싸우는 패턴 여덟, 균형치 · 그로기 · 넉다운. 체력이 60 % 에 닿으면 창이 하늘로 튕기고 라이덴이 한쪽 무릎을 꿇는다. 화면이 어두워지고 플레이어는 문 앞으로 돌아온다(4절 · 11.1절).
- 아직 없는 것: 2페이즈(번개 갑주를 입고 북 다섯의 실드로 싸운다. 체력은 60 % 에 멈춘다)와 3페이즈(60 ~ 0 %)의 싸움, 페이즈를 잇는 장면. 구상은 `tools/dev/plan/raiden/design.md` 다.

## 2. 남은 시스템과 폴더 (`data/rlk/function/`)

| 폴더 | 내용 | 손 / 생성 |
|---|---|---|
| `mboss/` | 보스 엔진: 레지스트리(홍련 n 21 · 라이덴 n 22) · 시작 · 정리 · 타격 · 위험 지대 · 연출 카메라 · 시험 명령 | `build_mboss_core.py` |
| `mboss/arena/`, `mboss/ar/` | 경기장 둘: 짓기 · 확인 · 겉모습 · 청크 고정. `hr_field`(n 5: 달밤 · 붉은 밤 · 어둠)의 은빛 억새밭 · 비석 · 장대숲은 `tools/mboss_arena_hr_field.py` 와 `tools/dev/plan/split/map.md` 14절, 일심정토 `rd_plane`(n 6)은 `tools/mboss_arena_rd_plane.py` 와 `map.md` 15절 | `build_mboss_arena.py` (`ar/` 는 core) |
| `boss/scarlet/` | 홍련 모듈(패턴 · AI · 보호막 · 궁극기 · 컷신 · 엔딩) / `rig/` 리그 / `fx/` 효과 킷. 동작 · 칼 궤적 · 이펙트의 설계는 `tools/dev/plan/split/scarlet_motion.md` | `build_mboss_scarlet.py` / `build_scarlet_rig.mjs` / `build_mboss_hr_fx.py` |
| `boss/raiden/` | 라이덴 모듈(1페이즈): `core/` 시작 · 매 틱 · 피해 · 넉다운 · 60 % 의 끝(`core/yield/` → `core/over`) / `ai/` 걷기와 고르기 / `p/<패턴>/` 패턴 여덟(물레는 셋 `wheel_a` ~ `wheel_c`, 발목 베기는 둘 `ankle1` `ankle2`) / `test/` 시험 / `rig/` 리그(부품 15개와 그림자) / `fx/` 물결 · 불티 · 소리. 박자 · 이름 · 숫자의 표는 `tools/mboss_raiden/api.py`, 설계와 동작은 `tools/dev/plan/raiden/` 의 `design.md` · `motion.md` | `build_mboss_raiden.py` / `build_raiden_rig.mjs` / `build_raiden_fx.py` |
| `boss/test/` | 시험 별칭 `special` · `pattern` · `lock` · `kill` · `abort` · `stop` | `build_mboss_core.py` |
| `raiden/` | 라이덴의 세 페이즈의 모델만 세우고 치우기(11.11절). 싸움은 위의 `boss/raiden/` 이다 | `tools/raiden/build_raiden.mjs` |
| `story/` | 이야기의 장면 다섯(11.12절): 함께 쓰는 `go` · `tick` · `stop` … 과 장면마다의 폴더 `a` `b` `d` `g` `e` / `fx/` 장면의 효과(균열 · 번개 · 검기 · 물결 …) / `surf/` 일심정토의 하늘과 거울 같은 물, 문의 소용돌이가 걷히는 모습 | `build_story.py` / `build_story_fx.py` / `build_story_surf.py` |
| `bossui/` | 보스의 이름 · 체력바와 그 아래의 게이지: 플레이어의 HUD 와 같은 네모, 숫자는 없다 | `build_bossbar.py` |
| `bal/` | 균형치 · 그로기 | `build_balance.py` |
| `player/def/` | 패링(「다른 손과 아이템 맞바꾸기」 키: 기본 F) · 닷지(「선택한 아이템 떨어뜨리기」 키: 권장 왼쪽 Shift) · 박자(퍼펙트 패링의 멈춤, 퍼펙트 닷지의 느린 화면: 3.3절) / `fx/g/` 패링 · 공격의 예고(3.2절)를 그리는 글리프 명령과 퍼펙트 닷지의 조각(`g/pd`) | 손 / `build_combat_fx.py` |
| `player/sk/`, `player/en/`, `player/kd/` | 베타 · 버스트 스킬(입력 `input` · `in/` · 단계 `s1` ~ `s4` · 버스트 `b1` ~ `b4` · 오버 드라이브의 버프 `od/` · 판정 `hit/` · 검기 `wave/`) · 에너지 · 플레이어의 넉다운. 설계와 값은 `tools/dev/plan/split/skills.md` / `sk/fx/` 스킬의 이펙트 | 손 / `build_skill_fx.py` |
| `player/hud/` | 화면 구석의 게이지(BU · BE · HP, 오버 드라이브의 남은 시간)와 스킬 안내: 액션바 한 줄로 그린다. 화면 구석으로 보내는 것은 리소스팩의 셰이더 / `def` 글리프 문자열 | 손 / `build_player_hud.py` |
| `player/` | 고정 스탯 · 체력 · 피격(`take_damage` · `hit_in`) · 넉백 · 공격 중 이동 규칙(`swing/`) · 사망 연출(`death/`) · 화면의 가상 마우스 포인터(`ptr/`: 지금은 사망 공간이 쓴다) · 접속(`join/`) | 손 |
| `combat/` | 평타 입력 · 선입력(`buffer`) · 4타 콤보 · 나가는 쪽(`face`: 스킬도 쓴다) · 전진(`lunge` → `lunge_tick`) · 판정(`hit_tick` → `strike`) · 히트스톱(`landed`) · `combat/apply`(물리만, 원소 · 레벨 보정 없음) | 손 |
| `char/` | 아바타: 입은 스킨과 무기 · 평타의 계수(`load_cur`: 한손검, 4타 100 · 100 · 110 · 140 % 물리. 스킨 셋은 그림만 다르다) | 손 |
| `settings/` | 설정(`rlk:settings`: 채팅의 글) · 스킨을 고르는 흰 방 `room/`(11.10절) / `room/slide/` · `room/figs` 넘기는 틱마다의 표 | 손 / `build_skin_room.py` |
| `char/motion/`, `char/cine/` | 아바타 리그(디스플레이 11개, 포니테일이 있는 이브는 14개): 동작 · 층 · 궤적 · 칼 넣기 · 박자 · 사망 동작 / 컷신 배우. 설계와 값은 `tools/dev/plan/split/avatar.md` | `build_player_rig.mjs`(`build_player_runtime` · `beat` · `cine` 를 부른다) |
| `view/` | F5 위쪽 시점 · 아바타의 이동(`move` · `lead*` · `idle`) · 조준 보정(`lock`) · 몸의 규칙 · `post/` 화면 전체의 효과를 걸고 빼는 곳(3.2절) · `moon/` 연출이 달을 옮기고 되돌리는 곳 / `talk/` 대사 표시(말하는 사람의 이름 · 가는 줄 · 한 글자씩: 컷신에서는 화면 아래, 그 밖에는 체력바 자리의 아래; 한 줄이 함수 하나 `l/<번호>`, 플레이어의 이름을 읽어 넣는 `name/`, 스페이스 키의 그림 `key/space`) · `skip/` 컷신의 건너뛰기 표시(화면 오른쪽 위의 SPACE 막대와 원) | 손 / `build_dialogue.py` · `build_skip.py` |
| `diff/` | 난이도 넷(3.4절): `apply` = 난이도에서 나오는 수를 모두 만드는 한 곳 · `set` = 고르기(설정이 부른다) | 손 |
| `mob/` | 몹 공통층(체력 · 체력바 · 경직 · 넉백 · 방패 · 베타 · 버스트 스킬의 끊기와 넉다운). 커스텀 몹은 없다(8절) | 손 |
| `field/` | 맵: 골짜기 짓기(`build/*`) · 관문 닫기 · 열기(`gate/*`; `gate/ledge` 는 길 위로 나온 바위 턱의 배리어) · 하늘 고리(`sky/*`) · 전장의 억새 베기와 되살리기(`reeds/*`) · 하늘 카드와 비석(`cards/*`) · 접근로의 등불과 나무(`approach/*`) · 일심정토로 통하는 문과 그 둘레의 땅(`door/*`: `tools/field_door.py`) · 맵 지점(저장소 `rlk:field map`) | `build_field.py`(맵 레인) |
| `flow/` | 게임 흐름: 접속 · 맵 짓기 대기(`hold/`) · 이야기의 걸음(`op/`: 처음의 설정 · 장면 · 검은 화면 아래의 먼 이동 `op/black/`) · 함께 걷는 홍련(`cp/`) · 길에서 조작을 배우는 줄(`ls/`) · 공터 Z0 ~ Z4(`zone/` · `tr/`) · 관문(`gate/`) · 문 앞과 라이덴전의 앞뒤(`door/`) · 경기장 입구(`arena/`) · 사망 · 클리어(`clear/`) · 시험 명령(`test/`) (5절 · 11절) | 손 |
| `snd/` `help/` `util/` `dev/` | 효과음 묶음 · 명령 도움말 · 도구 · 개발자 모드(`dev/toggle` · `dev/refill`) | 손 |

몸의 규칙(보스와 겹치지 않음)은 `mboss/`(생성) 와 `view/` 에, 공격 중 이동 규칙은 `player/swing/` 에 있다. 몹 상자(`tick.mcfunction` 의
세 줄 `x=-192,dx=1280,y=120,dy=400,z=-192,dz=960`: x −192 ~ 1088, y 120 ~ 520, z −192 ~ 768)는 골짜기(z 35 ~ 621)와 경기장(z −40 ~ 56)과
일심정토(x 192 ~ 367, z 352 ~ 527)를 모두 덮는다. 손으로 쓴 다른 상자(경기장 쓸기 · 조준)는 작은 상대 상자라 그대로다.

## 3. 고정 스탯 (`load.mcfunction` 「고정 스탯(조절 지점)」)

| 값 | 상수 | 적용 |
|---|---|---|
| 플레이어 최대 체력 268 · 공격력 22 · 방어력 38 | `#stHp` · `#stAtk` · `#stDef tmp` | `player/stats` → `maxHealth` · `atk` · `def` |
| 치명타 확률 10 % · 치명타 피해 150 % | `#stCrC` · `#stCrD tmp` | `critChance` · `critDamage` |
| 이동 속도 · 공격 속도 100 % | (고정) | `moveSpeed` · `atkSpeed` |
| 방어 상수 K = 160 | `#defK tmp` | 받는 피해 = 원피해 × K / (K + 방어력) × `#stIn` % (`player/take_damage`) |
| 받는 피해: 보통 228 % | `#stIn tmp`(`diff/apply`) | 방어 뒤에 곱한다: 보스 · 몹 · 바닐라의 피해 모두(`player/take_damage`). 최대 체력의 비율로 깎는 연격 실패만 `api.FAIL60_PM`(보통 90 %)으로 따로 정하고, 난이도의 %(`#lvIn opt`)는 `ult/fail60` 이 곱한다 |
| 주는 피해: 보통 100 % | `#stOut tmp`(`diff/apply`) | 평타 · 스킬 모두, 그로기 보너스 뒤에 곱하고 반올림한다(`combat/apply_mods`). 진짜 피해(컷신의 체력 단계)에는 붙지 않는다 |
| 평타 계수 1 ~ 4타 100 · 100 · 110 · 140 % | `char/load_cur` 의 `na1` ~ `na4` | `combat/strike` |
| 홍련 체력 5049 · 공격 12 · `dmgMul` 135 % · `atkMul` 145 % | `tools/mboss_registry.json` | 보스 원피해 = 12 × 패턴 계수 × 135 % × 145 % |
| 라이덴 체력 3700(1페이즈에서 깎는 것은 60 % 까지, 곧 1480) · 공격 · `dmgMul` · `atkMul` 은 홍련과 같음 | 같은 파일. 패턴 계수는 `tools/mboss_raiden/api.py` 의 `PCT` · `HITS` | 같은 식. 계수는 보통 난이도에서 최대 체력의 8 ~ 22 % 가 되게 골랐다 |

기준은 홍련을 만나는 16레벨 캐릭터다(옛 레벨 곡선의 값). 예: 보스의 100 % 타격은 12 × 1.35 = 16, × 1.45 = 23, 방어 뒤 18, × 2.28 = 41 이다(보통).
12-23d 에서 주는 피해와 받는 피해를 모두 1.5배로 올렸다(사용자: 「주는 피해와 받는 피해 모두 늘려. 50%정도」): 공격력 18 → 27(평타 · 스킬 모두), 받는 피해 100 → 150 %,
연격 실패의 벌 최대 체력의 50 → 75 %(이것만으로는 죽지 않는다). 옛 18 은 38 에 레벨 보정(115 / 239)을 미리 곱한, `roguelike/` 와 같은 값이다. 아래의 승률과 싸움 길이는 그 전의 것이다.
12-24e 에서 받는 피해를 150 → 190 % 로 올리고(한 대로는 9 → 11, 12 → 15) 공격력을 27 → 22 로 낮췄다(사용자: 「받는 대미지를 좀 키우고, 주는 대미지는 좀 낮춰」; 수치는 내가 정한 것). 연격 실패의 벌은 75 % 그대로다. 템페스트의 회복은
그때까지의 30 % 다(사용자): 다 맞으면 최대 체력의 35 → 10.5 %.
12-24g 에서 받는 피해를 190 → 228 % 로 바꿨다(사용자: 「받는 피해 +20%」; 공격력은 22 그대로). 연격 실패의 벌도 최대 체력의 75 → 90 %(이것만으로는 죽지 않는다)다. 템페스트는 회복이 10.5 → 15.75 %, 대미지가 -30 %(다 맞으면 526 → 370)다
(「템페스트 회복량 +50%, 대미지 -30%」; 사용자: 「템페스트 대미지만이야」). 이것이 난이도 보통이고, 나머지 셋은 3.4절이다.
`atkMul` 의 옛 값은 323 이다. 그때의 홍련전에는 회복 수단이 없어(지금은 버스트 스킬 템페스트가 회복한다), 323 에서는 신호의 80 % 에 맞춰 누르는 보통 플레이어(시뮬 봇, 오차 ±1.5틱)가 한 번도
이기지 못했다(10판 0승). 145 에서는 한 번 도전에 약 40 %(21판 8승), 신호의 95 % 를 맞추는 잘하는 플레이어는 5판 5승이다(12-22c, 내가 정한 것). 싸움 길이(걷기만
하며 때리면 약 180초)는 그대로다. 진 13판 가운데 12판은 연격 때문이다: G1 실패는 최대 체력의 절반(그때의 `api.FAIL60_PM` 500), G2 실패는 즉사라 `atkMul` 로는 바뀌지 않는다.
세기를 더 바꾸려면 난이도 넷을 함께는 `diff/apply` 의 「보통의 값」, 홍련의 타격만은 `atkMul`, 연격 실패의 벌만은 `FAIL60_PM` 을 고친다.
12-22d 의 새 평타(4타, 한 바퀴의 초당 피해는 옛 2타와 같음)와 이동으로 다시 쟀다: 보통 플레이어 18판 7승(39 %), 잘하는 플레이어 6판 6승, 이긴 싸움의 길이 132 ~ 140초.
진 11판은 모두 연격 때문이다(G1 실패 10 · G2 실패 1). 그래서 `atkMul` 은 145 그대로다.
`player/stats` 는 `player/init` · `player/join/rejoin`(다시 접속) · `load`(접속 중인 플레이어)가 부른다. `#stHp` 를 바꾸고 `/reload` 하면 현재 체력도 같은 비율로 맞춘다.
위의 승률은 모두 스킬이 없던 때의 것이다. 베타 · 버스트 스킬이 생긴 뒤로는 다시 재지 않았다(10절).

### 3.1 베타 스킬 · 버스트 스킬 · 에너지 · 넉다운 (사용자 12-23)

규칙 · 틱 표 · 이름의 약속은 모두 `tools/dev/plan/split/skills.md` 에 있다. 값을 바꾸는 곳은 `player/sk/load` 의 「조절 지점」이다.

| 값 | 점수(목표 `sk`) | 지금 |
|---|---|---|
| 에너지의 가득 · 베타: 퍼펙트 패링 · 평타 2타와 4타 적중(극한에서는 4타만: 3.4절) · 버스트: 퍼펙트 닷지 (네모 수, 네모 넷 = 한 칸) | `#enMax` · `#gPP` · `#gHit` · `#gPD` | 32 · 2 · 1 · 3 (`#enMax` 는 아래) |
| 베타 스킬 하나의 소모량(네모) | `#cost` | 8 (두 칸; 아래) |
| 1 트리플렛 세 타 · 쿼드러플렛 (공격력의 %) | `#c11` `#c12` `#c13` · `#c14` | 160 · 160 · 200 · 340 |
| 2 슬래시 · 크레센트 슬래시 | `#c21` · `#c22` | 460 · 300 |
| 3 실드 브레이커 · 듀얼 브레이커의 한 발 | `#c31` · `#c32` | 220 · 240 |
| 4 쇼크 웨이브 두 검기 · 크로스 웨이브 | `#c41` `#c42` · `#c43` | 150 · 150 · 240 |
| 버스트 스킬의 소모량(네모): 1 · 2 · 3 · 4 | `#cb1` ~ `#cb4` | 12 · 12 · 12 · 16 (세 칸 · 네 칸; 아래) |
| 버스트 1 퍼니싱 엣지 · 2 라이징 브레이크 · 3 오버 드라이브 (공격력의 %) | `#c51` · `#c52` · `#c53` | 900 · 1200 · 250 |
| 버스트 4 템페스트: 검광 한 번(열 번) · 마지막 베기 | `#c54` · `#c55` | 78 · 910 |
| 템페스트의 회복(최대 체력의 만분율): 닿은 검광마다 · 마지막 베기 | `#hl1` · `#hl2` | 135 · 225 (다 맞으면 1575 = 15.75 %) |
| 오버 드라이브: 길이(틱) · 근접 피해(%) · 평타의 시계가 100틱에 더 가는 틱 | `#odL` · `#odD` · `#odS` | 400 · 135 · 35 |
| 슈퍼아머 동안 받는 피해(%) | `#saDmg` | 50 |
| 누워 있는 시간(틱): 플레이어 · 작은 적 | `#kdLie` · `#kdMob` | 100 · 60 |
| 완전히 넘어진 뒤 스페이스바로 일어날 수 있기까지(틱; 넘어지는 데 14틱) | `#kdUp` | 2 |

`#cost` · `#cb1` ~ `#cb4` · `#enMax` 는 화면의 그림에도 들어 있다. 바꾸면 `tools/build_player_hud.py` 의 `COST`(스킬 칸의 숫자와 네모) · `CELLS`(게이지의 칸 수)와 `player/hud/tick` 의 밝아지는 조건(네모 8 · 12 · 16)도 같이 고쳐
`--resourcepack` 으로 돌리고 새 리소스팩을 낸다. 나머지 값은 `/reload` 만으로 바뀐다.

- 스킬 · 추가타의 이름은 화면에 뜨지 않는다. 나중에 만들 튜토리얼에서 쓰는 이름이다(사용자).
- 버스트 스킬 1 ~ 3 은 베타처럼 슈퍼아머, 템페스트는 동작 내내 무적이다. 1 · 2 · 4 는 홍련이 방금 넘어졌다 일어났어도 다시 넘어뜨린다. 라이징 브레이크는 균형치도 두 칸 깎는다. 오버 드라이브의 버프는
  평타 · 근접 스킬 · 버스트 스킬의 피해와 평타의 속도에 붙고, 날아가는 검기에는 붙지 않는다.
- 시험: `function rlk:player/en/full`(두 에너지 가득; 플레이어로 실행) · `function rlk:player/kd/test`(넘어뜨리기).

### 3.2 전투의 신호와 화면 효과 (12-24b · 12-24c, 사용자의 영상에 맞춤)

- **칼빛**은 모두 자홍이고, 바깥 테의 색이 종류를 알린다: 흰 테 = 패링할 수 있음, 금 테 = 노란 공격, 연보라 테 = 보라 공격, 푸른 빛 = 청광. 패링할 수 있는 타격에는 7틱 전에 칼 위의 금빛 별이 온다. 별과 함께 나던 종소리는 난이도가 쉬움일 때만 난다(3.4절).
- **막을 수 없는 공격의 예고**(12틱 이상 전): 노랑 = 등 뒤의 속 빈 고리와 가슴 앞을 지나는 물결 실, 보라 = 칼 쥔 손 앞에서 도는 네 갈래 별, 파랑 = 고리에 원반이 차오르다 터짐. 저마다 몸의 윤곽선이 함께 빛난다(노랑 10 · 보라 8 · 파랑 8틱).
  멀수록 크게 그린다(5칸 밖 1.22배, 9칸 밖 1.48배).
- 센 공격을 하는 동안 홍련의 몸이 빛나고(분홍 · 금빛), 2페이즈의 분신은 속이 찬 분홍 흰빛이다. 베인 땅의 억새는 자홍으로, 패링한 자리는 주황으로 물든다.
  황광 섬월에서는 몸이 빛의 공으로 흩어져 조준이 잠길 때까지 공만 보인다. 그동안에도 맞고, 맞으면 공이 번쩍인다.
- **공격마다의 모습** (괄호는 패턴이 시작하고부터의 틱; 만드는 곳은 `tools/mboss_scarlet/` 의 `p1.py` · `p_ghost.py`, 틱마다의 표는 `tools/dev/plan/split/scarlet_motion.md` 5절):
  - 쌍월참 · 오연 반월: 첫 베기(14)의 칼빛 안쪽에 테가 하나 더 있고, 칼이 멎는 곳에 흰 불꽃이 인다. 두 연속기는 오연 반월의 세 번째 베기를 알리는 금빛 별(38)까지 같은 동작이다.
  - 후방 섬보(시험 번호 5; 싸움에서는 고르지 않는다): 떠나는 자리에 꽃잎과 흙먼지가 일고, 지나는 길에 옅은 몸 자국이 남는다.
  - 돌진 삼월참: 돌진(14) 뒤의 세 베기(38 · 48 · 60)마다 큰 초승달 하나.
  - 회전 월륜: 바퀴(14 · 24 · 34 · 44, 2페이즈는 54 까지)마다 높이와 기울기가 다른 빛의 원판. 셋째와 다섯째가 가장 낮고 크다.
  - 황광 원참: 잠긴 자리의 땅이 터진다(28): 흰 분홍 원판과 기울기가 다른 두 고리. 플레이어가 비켜도 그 자리에서 터진다.
  - 황광 낙참: 떠 있는 동안 칼자루에 네 갈래 별(14 ~ 19). 비단 같은 빛의 띠를 끌며 떨어져 잠긴 자리에서 방사 모양으로 터진다(22).
  - 황광 섬월: 빛의 공(10 ~ 18), 잠금(19), 돌진(24 ~ 26). 돌진이 끝나는 틱에 판정과 같은 반지름 4.5칸의 원반이 열린다.
  - 황광 난참: 판정은 돌진이 지나온 길과, 잠긴 자리에서 엇갈리며 흰 심의 자홍으로 켜지는 선 셋(12 x 1.6칸)이다(22). 모두 한 번의 타격이다. 그 뒤에 늘어나는 가는 빛에는 판정이 없다.
  - 청광 돌파: 돌진하는 몸 뒤로 푸른 흰 빛줄기가 뻗고(21 · 22), 판정 틱(22)에 찌른 선 전체가 푸른 창으로 켜진다.
  - 자광 십자참: 잠긴 자리의 X 모양 폭발(16)과 홍련 둘레의 돔(28).
  - 낙월 사선: 플레이어 앞 3.7 ~ 4.2칸 · 높이 2.2칸에 떠서 하늘에서 땅으로 초승달 셋을 내리친다(20 · 30 · 40). 공중에서 베는 공격(이것과 자영 포박, 월하 낙참의 첫 타)의 별은 모자 위가 아니라 홍련의 옆에 뜬다. 떠 있는 동안(8 ~ 41) 기본 공격은 1 · 2타가 그녀의 발에서 3칸 안에서만 닿고 3타는 닿지 않는다. 4타와 스킬은 제 거리대로다(`combat/apply`).
  - 자영 포박 · 천공 낙월: 귀신 몸으로 날아들어 잡고(20; 잡지 못하면 거기서 끝난다), 차고 떠올라 빛줄기(43)와 급강하(59), 다시 떠올라 하늘 기둥(95). 빛줄기 뒤에 걸리는 보랏빛 실 셋(45 · 47 · 49)은 피해가 없다.
  - 공간 참: 두 베기(24 · 46)에 화면이 유리처럼 갈라졌다가 조각으로 쏟아진다. 세계에는 그녀 둘레로 비스듬히 꽂힌 빛줄 5개가 둘째 베기까지 남는다. 둘째 베기 뒤에는 빛의 실 9줄이 화면에 걸려 있다가 가늘어진다(51 ~ 75).
  - 자영 연참 · 필살 · 자영 연참의 끝: 마지막 분신 뒤에 화면 위에서 거꾸로 떨어져 플레이어 앞에 칼을 꽂는다(205 · 227). 이 폭발과 번개는 피해가 없다. 갓 밑으로 웅크렸다가 치고 들어오는 것이 마지막 타격이다(220 · 242). 게이지가 비었으면 7틱 전에 금빛 별(쉬움에서는 종소리도)이 오고, 칸이 남았으면 막을 수 없으므로 오지 않는다.
    게이지가 비었으면 패링을 누르지 않아도 칼을 맞댄 채 장면으로 이어진다: 체력 60 %의 연참 뒤에는 반격 장면(`repel`), 5 %의 연참 뒤에는 엔딩 직전의 장면(`last`)과 엔딩.

화면 전체의 효과는 리소스팩의 셰이더(`posteffect`)다. 원본은 `tools/post_fx/`(효과마다 `.fsh` 하나, 표는 `*.py`), 만드는 것은 `tools/build_post_fx.py`, 데이터팩에서 걸고 빼는 곳은 `view/post/` 다.

| 효과 | 언제 | 거는 곳 · 빼는 곳 |
|---|---|---|
| `rlk:parry` | 퍼펙트 패링: 가장자리의 방사 흐림과 접점의 주황 빛(8틱). 그 앞에 빛의 줄 · 별빛 · 불티, 뒤에 금빛 번개 | `view/post/parry` · 박자의 8틱과 `player/def/beat/end` |
| `rlk:pdodge` · `rlk:pdodge2` | 퍼펙트 닷지: 첫 프레임에 세계가 어두운 잿빛이 되어 9틱까지 그대로 있다가 10 ~ 14틱에 제 밝기로 돌아온다. 색이 남는 것은 진홍으로 물든 아바타, 몸에서 나와 뒤로 끌리는 붉은 안개와 찢긴 결, 발밑의 붉은 빛(17틱까지), 그리고 경기장에서는 막을 수 없는 공격의 예고 색이다(골짜기에는 그런 예고가 없고, 같은 노랑의 꽃이 있다). 둘은 같은 효과다: 걸려 있는 동안 또 피하면 다른 이름을 건다 | `player/def/fx/pd_tick` → `view/post/pdodge` · `player/def/beat/end`(`fx/pd_off`) |
| `rlk:hit` · `rlk:hit_big` | 체력이 줄어든 타격: 붉은 가장자리(6틱 · 막을 수 없는 큰 공격 8틱) | `player/take_damage` → `view/post/hit` · 예약 `view/post/hit_off` |
| `rlk:lowhp` | 체력이 4분의 1 아래: 네 모서리가 20틱에 한 번 붉게 뛴다 | `player/hud/hp` → `view/post/low` |
| `rlk:ult_a` · `rlk:ult_b` | 공간 참의 두 베기: 화면이 유리처럼 깨져 금이 식다가(첫 판정 24), 조각이 되어 카메라 앞으로 쏟아진다(둘째 판정 46) | 패턴의 20틱 · 44틱(`view/post/ult_b`). 맞은 붉은 화면 위로 25틱 · 47틱에 다시 건다 → 44틱의 예약(41틱 뒤)과 취소가 `view/post/ult_off` |
| `rlk:a9_burst` · `rlk:a9_far` | 황광 원참의 판정 틱(28): 두 틱 동안 들이 희게 타고, 자리의 땅이 분홍빛을 받고, 화면이 자리를 돌며 쓸리고, 색이 갈라지고, 귀퉁이가 자홍빛(11틱). 플레이어가 자리에서 3.4칸 밖이면 `a9_far`(귀퉁이만) | `boss/scarlet/p/a9/k/28` → `view/post/yellow_off`(40틱 · 취소) |
| `rlk:a10_burst` | 황광 낙참의 판정 틱(22): 세 틱 동안 들이 희게 타고, 바깥으로 당겨지는 방사 흐림과 땅의 분홍빛(8틱). 플레이어가 자리에서 3.4칸 안일 때만 | `boss/scarlet/p/a10/k/22` → `view/post/yellow_off`(30틱 · 취소) |
| `rlk:cut_veil` | 황광 난참: 선 셋이 지나간 다음 틱부터 5틱, 가장자리의 분홍 막과 색 갈라짐 | `boss/scarlet/p/kcut/k/23` → `view/post/cut` · 예약 `view/post/cut_off`(6틱 뒤)와 취소 |
| `rlk:lens_*` | 모든 컷신의 렌즈: 그 컷의 인물은 또렷하고 뒤는 멀수록 흐리다. 흐려지는 정도는 모든 컷이 같고(가장 먼 곳에서 반지름이 화면 높이의 0.6 %), 초점이 닿는 거리만 컷마다 다르다 | 컷신의 틱(`tools/mboss_scarlet/post.py` 의 `LENS` 표). 색 · 빛 · 기울기는 늘 그 위에 얹힌다 |
| `rlk:cs1_*` | 2페이즈 전환 컷신: 맞부딪힌 칼의 빛, 갓 밑을 당겨 잡는 렌즈, 꽃잎, 화면이 갈라지며 붉은 들이 드러남(`hr_design.md` 3.2절) | 컷신의 틱 |
| `rlk:cs0` · `rlk:cs0_close` | 등장 컷신과 2페이즈 전환 컷신 앞부분의 밤(남색 달빛 · 먼 안개 · 번짐)과 그 근접 컷의 밤 | 컷신의 틱(`tools/mboss_scarlet/{intro_set,seq}.py`) |
| `rlk:last_*` | 엔딩 직전의 장면: 뒤로 던져지는 화면(`back`), 위에서 본 여덟이 달려드는 어둠과 줄무늬(`rush`), 빛의 꽃(`bloom`), 하얀 종이 위의 두 사람과 자줏빛 한 줄(`ask`), 먹과 진홍의 판화(`ink`) | 컷신의 틱(`tools/post_fx/ending.py`) |
| `rlk:clash*` · `air_*` · `tilt_*` · `talk_*` · `fade_star` | 반격 장면과 엔딩: 부딪힌 칼의 빛 15가지, 하늘만 보이는 공중의 화면, 기울어진 화면, 대화의 공기, 칼이 흩어지는 별빛 | 컷신의 틱(`tools/post_fx/ending.py`) |
| `rlk:play_moon` · `rlk:play_red` | 경기장에서 싸우는 동안의 색: 1페이즈는 등장 컷신의 밤(`cs0`), 2페이즈는 반격 장면 · 엔딩의 붉은 들판(`talk_soft.fsh`). 흐림은 없다. 앞길에서는 60틱에 걸쳐 그 색이 되고(`play_moon_in`), 걸어 나가면 걷힌다(`play_moon_out`) | `player/tick` → `view/post/grade` |
| `rlk:air_red` | 장면의 끝이 거는 플레이의 색: 붉은 들판(`play_red` 와 같은 그림) | 컷신의 틱 |
| `rlk:play_rd` · `rlk:op_air` | 일심정토의 색(같은 그림): 거기서 싸우는 동안(`play_rd`)과 그곳의 장면 a · e(`op_air`) | `player/tick` → `view/post/grade`(상자 x 192 ~ 367, y 190 ~ 250, z 352 ~ 527) · 장면의 틱, 층 `air` |
| `rlk:op_lids` | 장면 a: 눈꺼풀이 두 번 열리며 흐림이 걷힌다(20 ~ 140틱) | 장면의 틱, 층 `roll` |
| `rlk:op_static` · `rlk:op_tear` | 장면 a: 지직거리는 화면 10틱(33 · 100틱) · 컷(508)에 걸친 찢어진 잿빛 화면 3틱 | 장면의 틱, 층 `light` |
| `rlk:op_bolt` · `rlk:op_crack` | 장면 a: 창에 번개가 선 동안 9칸 밖의 어둠과 처음 6틱의 가로 빛(487 ~ 508) · 검기가 떠나는 순간의 깨진 화면(574 ~ 598; 흰빛에서 청보라로 식는다) | 장면의 틱, 층 `light` |
| `rlk:op_slow` | 장면 b: 홍련이 좀비에게 닿기 직전의 느린 한순간(1402 ~ 1424). 색이 빠지고 가장자리가 어둡다 | 장면의 틱, 층 `light` |

층은 겹치는 차례다: `air`(색) 위에 `roll`, 맨 위에 `light`. `op_*` 의 원본은 `tools/post_fx/opening.py` 이고, 장면이 거는 틱은 장면 파일의 `sc.post`(11.12절)에 있다.

- 플레이로 돌아가는 컷신의 끝에는 덮개가 없다(12-24f. 엔딩만 검게 닫힌다: 아래): 마지막 컷의 카메라가 플레이어의 시점 자리(아바타의 뒤, 5.6도 아래를 봄)로 가고, 그 화면 그대로 조작이 돌아온다. 마지막 두세 틱은 아주 조금 떠오르기만 한다: 풀린 뒤 게임이
  눈높이를 맞추며 올라가는 움직임이 그대로 이어받아 걸리는 데가 없다. 풀리기 5틱 전에 숨어 있던
  아바타가 배우의 자리와 자세로 서고, 1틱 전에 겹쳐서 보이고, 풀리는 틱에 배우가 사라진다(`mboss/cam/home` · `still` · `ready` · `release`; 카메라의 길은 `tools/mboss_scarlet/cam.py` 의 `Track.home`, 배우의
  마지막 자세는 `tools/player_motion/cine/clips.mjs`). 새 장면을 만들면 마지막 컷을 `Track.home` 으로 끝낸다.
  엔딩은 모자 인사 위로 검은 화면이 덮이고(30틱), 다 덮인 열 틱 뒤에 카메라를 플레이어의 시점으로 끊어 옮기고(`Track.home_cut`) 벤 억새를 되돌린다. 조작이 돌아오고 싸움이 정리되는 것도 그 아래에서 끝나고, 검은 화면은 플레이 위에서 36틱에 걸쳐 걷힌다. 싸움의
  정리(`boss/scarlet/fx/hud/e/ov_off`)는 이 덮개만 남겨 둔다(`#ovK hrFx`). 장면이 그 자리에서 끝나지 않으면(취소 · 전투의 정리) 예전처럼 플레이어가 홍련을 보고 선다.
- 퍼펙트 닷지의 모습은 셋이 함께 만든다(틱마다의 일은 `player/def/fx/pd_tick`). 아바타와 칼은 아이템의 물들임 값이 표식이라, `core/item`(원본 `tools/scarlet_item.fsh`)이 스킨의 밝기를 그대로 진홍의 농담으로 그리고 화면의 알파에도 표식을 남긴다.
  화면 효과는 그 알파로 몸을 알아본다. 그래서 그 아래에서 도는 다른 화면 효과는 알파를 그대로 넘겨야 한다(`build_post_fx.py` 가 마지막 패스에서 지킨다). 흩어지는 줄기 · 찢긴 조각 · 실 · 불티는 작은 모델이다(`tools/combat_fx_debris.py`).
- 모든 끝(연출 카메라가 풀릴 때 · 건너뛰기 · 취소 · 싸움의 끝 · 사망 · 재접속 · `rlk:reset`)은 `view/post/clear` 로 모두 끈다(경기장 안이면 플레이의 색만 같은 틱에 다시 건다: `view/post/grade_now`). 연출이 시작되면 `view/post/scene_in` 이 플레이의 색과 싸움의 효과만 뺀다. 서버가 걸린 목록을 플레이어 데이터에
  남기므로, 새 효과를 걸면 이 길들에서 빠지는지 본다.
- 컷신의 잠금은 장면이 끝날 때까지 틱마다 다시 요청된다. 도중에 풀리면(다른 명령 · 지워진 카메라나 아바타 · 바뀐 게임 모드) 다음 틱에 다시 잡고, 그 틱에 걸려 있어야
  할 효과와 달의 자리도 되돌린다(`boss/scarlet/seq/<장면>/lock` · `again` · `actor`). 되돌릴 목록은 생성기가 장면의 타임라인에서 읽는다: 효과의 틱을 고쳐도 따로 고칠 것이 없다.
- 컷신 건너뛰기: 등장 · 2페이즈 전환 · 엔딩은 스페이스를 길게 누르면 장면의 마지막 부분으로 가서 거기서부터 이어진다(`api.SKIP_TO`: 등장은 착지한 뒤 열한째 대사부터 8.6초, 2페이즈 전환은
  열다섯째 대사 1초 앞부터 7.7초, 엔딩은 갓 인사와 마지막 대사 8.8초). 패링 패턴이 끝날 때의 장면 둘(`repel` · `last`)은 건너뛰지 못하고 표시도 뜨지 않는다. 마지막 부분이 시작되기 20틱 앞까지 틱마다
  `view/skip/tick` 을 부르고, 스페이스를 20틱 누르고 있어 1 이 돌아오면 그다음 틱에 `boss/scarlet/seq/<장면>/skip` 이 마지막 부분의 바로 앞 틱의 모습(두 사람의 자리와 자세 · 소품 · 카메라 · 화면 효과 · 달 ·
  억새 · 음악)을 짧은 암전(0.3초) 아래에서 한 번에 세운다. 그 뒤는 다 보았을 때와 같은 줄이 돈다. 자리와 효과는 생성기가 장면의 표에서 읽는다. 그 밖에 장면이 바꾸는 것(들판의 모습 · 음악 · 체력 · 소품)을 타임라인에 더하면 그 장면의 `write(..., land=…)`(`tools/mboss_scarlet/seq.py`)에도 더한다.
- 클라이언트는 셰이더를 처음 쓸 때 만드느라 잠깐 끊긴다. 싸움과 장면의 효과는 접속한 뒤 처음으로 검은 화면 아래에서 시작하는 장면(새 세계에서는 장면 a, 오프닝이 끝난 세계에서는 그다음 장면)에서 한 번씩 미리 건다(`view/post/scene_in` → `view/post/warm` · `warm_scenes`, 접속마다 한 번).
- 모드 소듐(Sodium)만 켠 화면은 바닐라와 거의 같다. 소듐은 블록을 제 셰이더로 그려 `core/terrain.vsh`(억새의 바람 · 눈앞에서 비키는 억새 · 연못의 밤빛)를 읽지 않으므로, 바람은 이삭의 그림이 스스로 휘어서
  내고(`rlk:block/reed_wind_*`) 나머지 둘은 소듐도 읽는 바닐라의 `include/oit.glsl` 에 더한 함수가 맡는다(`tools/build_field_rp.py` 의 머리글). 켤 때마다 뜨던 붉은 비호환 알림은 `pack.mcmeta` 의 `sodium` 칸이
  막는다. 소듐에서 다른 점: 바람이 들판을 건너가는 물결과 그 빛이 없이 이삭마다 제자리에서 흔들리고, 눈앞의 억새는 땅으로 가라앉는 대신 성겨지며 사라지고, 전장 밖의 물도 어둡다. 소듐의 파일을 고쳐 넣지는
  않는다: 소듐이 판을 올리면 지형이 통째로 깨진다.
- 셰이더 모드(Iris 등)를 켜면 `posteffect` 와 코어 셰이더 덮어쓰기가 듣지 않을 수 있다. 판정과 예고는 그대로고 화면 효과만 없다. 2페이즈 전환은 흰 화면으로 넘어간다.
  공간 참은 그녀의 몸에서 터지는 흰 섬광(판정마다 2틱)과 세계에 남는 빛줄 5개가 두 판정을 알린다.
- 패턴이 시야를 넓힐 때는 `view/post/fov`(이동 속도 속성의 수정자 `rlk:pat_fov`)를 쓴다. 플레이어는 좌석에 앉아 있어 걷는 속도는 그대로다.
  쓰는 공격(틱과 값): 황광 원참 8 0.12 · 11 0.22 · 14 0.33 · 40 끝, 황광 낙참 2 0.12 · 5 0.24 · 8 0.33 · 22 0.2 · 25 0.08 · 28 끝, 황광 섬월 8 0.08 · 12 0.165 · 26 끝, 공간 참 24 0.165 · 40 끝 · 46 -0.12 · 54 끝.
  패턴의 끝 · 취소 · 연출의 시작 · `view/post/clear` 가 `view/post/fov_off` 로 되돌린다.

### 3.3 퍼펙트 닷지의 느린 화면 (사용자 12-24)

사용자: 「적 공격이 닿기 직전 닷지를 하면 약간의 슬로우 모션이 발생하고, 이브가 붉은색 이펙트에 휩싸이면서 공격을 피해야 해. 지금은 슬로우 모션이 없어서 느낌이 안 살아」. 함수는 `/tick rate` 를 쓸 수 없으므로 느린 화면은 세계의
시계를 멈춘 틱(`#btHold cb` 1)으로 만든다. 서버의 틱과 플레이어 쪽(아바타 · 카메라 · 그 이펙트 · 음악)은 제 속도로 흐른다.

| 실제 틱(0 = 맞았을 틱) | 세계 | 아바타(클립 `pdodge` 와 앞 · 왼쪽 · 오른쪽의 셋) | 가는 거리(합 1.62칸, 누르고 있는 쪽) |
|---|---|---|---|
| 0 ~ 2 | 0 에 돌고 1 · 2 · 3 멈춤 | 누른 틱에 바로 떠오른다 | 0.24 · 0.42 · 0.3칸 (`player/dodge/speed5`) |
| 3 ~ 9 | 4 와 8 에만 돈다 (4분의 1 속도) | 등을 젖히고 두 팔을 벌린 채 천천히 넘어간다 | 한 틱 0.044칸 (`player/dodge/drift`) |
| 10 ~ 13 | 10 과 12 에 돌고(절반) 12 부터 매 틱 | 휙 돌아 내려온다 | 0.152 · 0.112 · 0.088칸 |
| 14 ~ 24 | 제 속도 | 14 착지, 18 준비 자세 | |

- 시계는 `player/def/beat/d/clock`, 시작은 `start_d`, 끝은 `end`(24틱; 사망 · 연출 · 다음 박자 · `/reload` · `rlk:reset` 이면 그 자리에서). 멈춘 틱은 여덟이고 1 ~ 15틱에는 맞지 않는다: 세계의 틱으로 일곱이라 이어지는 타격과의 간격은 전과 같다. 판정의 창 ·
  재사용 대기 · 기억한 누름은 모두 세계의 틱으로 센다. 시야는 조금 당겨졌다가 10 ~ 12틱에 돌아온다(`rlk:beat_fov`). 닷지 도중의 평타 · 패링 · 스킬은 동작만 끊고, 느린 세계는 끝까지 간다.
- 그동안 홍련과 이펙트가 뚝뚝 끊기지 않고 그 속도로 이어 움직이는 것은 `player/def/beat/st/*` 가 맡는다. 세계가 돈 틱의 맨 끝(`st/late`)에 48칸 안의 세계 쪽 디스플레이마다 남은 움직임의 길이를 다음 세계 틱까지의
  실제 틱 수(4 4 2 2)배로 고쳐 쓰고, 12틱에 모두 되돌린다(`st/off`). 홍련의 걸음과 돌진은 첫 네 틱에도 같은 빠르기로 이어지게 따로 나눠 보낸다(`st/lead*`).
- 두 틱 이상 걸려 움직이는 디스플레이는 「제 시계로 끝나는 때」를 `PortalCooldown` 에 같이 적어야 한다(`st/left` 가 남은 길이를 거기서 센다). 홍련의 리그 · 칼의 빛 · 글자 카드 · 예고의 빛의 생성기가 그렇게 쓴다. 새 디스플레이는 태그
  `rlk_mb_aux` 가 있으면 함께 느려진다. 매 틱 도는 예약 함수는 멈춘 틱(`#btHold cb` 1)에 쉬어야 한다.
- 화면 색과 몸을 감싸는 이펙트는 박자의 틱마다 한 번 불리는 `player/def/fx/pd_tick`(틱은 `#btA cb`, 0 부터)과 끝의 `player/def/fx/pd_off` 에 넣는다.
- 가는 쪽(사용자 12-24: 「퍼펙트 닷지 시 이동하는 게 뒤로만 움직이는 것이 아닌 누르고 있는 방향대로 움직이도록 변경, 이동 거리 -40%」): 피한 순간에 누르고 있는 이동 키의 쪽, 없으면 닷지를 누를 때의 쪽, 그것도 없으면
  공격한 적에게서 멀어지는 쪽(`player/dodge/way`). 몸은 적을 보고, 앞은 앞공중돌기 · 옆은 옆돌기 · 뒤는 뒤공중돌기로 넘는다. 작은 몹의 넓은 닷지도 같은 규칙이다.
- 시험: `tools/dev/sim/sk/test_beat.py`(시간표) · `test_dodge.py`(쪽과 거리). 느리게 볼 때는 `/tick rate 5`.

### 3.4 난이도 (사용자 12-24, 12-24g)

점수 `#lv opt` 하나가 월드에 남고(0 쉬움 · 1 보통 · 2 어려움 · 3 극한), 거기서 나오는 수는 모두 `diff/apply` 한 곳에서 만든다. 고르는 것은 설정이 부르는 `function rlk:diff/set {n:0..3}` 이다. %는 보통 기준이다(사용자).

| | 쉬움 | 보통 | 어려움 | 극한 |
|---|---|---|---|---|
| 받는 피해(방어 뒤에 곱함) `#stIn tmp` | 160 % (−30 %) | 228 % | 274 % (+20 %) | 296 % (+30 %) |
| 연격 실패의 벌(최대 체력의 몫; 이것만으로는 죽지 않음) | 63 % | 90 % | 108 % | 117 % |
| 주는 피해 `#stOut tmp` | 130 % (+30 %) | 100 % | 100 % | 100 % |
| 패링의 창: 퍼펙트 · 2단계 · 1단계의 끝(누른 틱 = 0, 그 틱 미만) `#parW3` `#parW2` `#parW1` | 4 · 7 · 11 | 4 · 7 · 11 | 3 · 6 · 10 | 3 · 6 · 10 |
| 닷지의 창: 퍼펙트 · 넓은 닷지(일반 몹 · 정예) `#dgPW` `#dgLW` | 4 · 8 | 4 · 8 | 3 · 7 | 3 · 7 |
| 패링 도우미 소리(패링할 수 있는 타격 7틱 전) `#cue opt` | 난다 | 없다 | 없다 | 없다 |
| 평타 2타의 베타 에너지(네모) `#en2 opt` | 1 | 1 | 1 | 0 |

- 새 월드와 난이도가 없던 월드는 보통이다. 사망 · 클리어 · `rlk:reset` · `/reload` · 다시 접속에도 고른 것이 남는다. `rlk:uninstall` 은 지운다.
- 싸우는 중에 바꾸면 그 순간부터 쓴다(모든 값은 맞고 때리는 순간에 읽힌다). 지금의 체력 · 에너지 · 홍련의 체력은 그대로다.
- 난이도로 바뀌지 않는 것: 5 % 의 연참을 놓치면 즉사, 공격의 순서 · 틱 · 범위 · 예고와 금빛 별, 적의 체력, 균형치 · 실드 · 게이지의 칸, 템페스트의 회복, 넉다운의 틱.

## 4. 전투 시작 · 정리 · 멈춤

- 시작: `function rlk:mboss/sp/start {id:"scarlet"}` · `{id:"raiden"}` (실행자 상관없음).
  - 거절하는 경우: `'player'` 태그 플레이어가 없을 때, 전투 중일 때(`#mbOn mb 1`), 이미 기다리는 중일 때(`#spWait mb 1`), 맵을 짓는 중일 때
    (`#fieldBuilt field` 가 1 이 아님: 처음 짓기 · 다시 짓기 — 그동안 흐름이 플레이어를 대기 칸에 두므로, 전투의 이동과 서로 당기지 않게).
    이때 `#spOk mb 0` 이고 화면에는 아무것도 뜨지 않는다(이유는 아래 시험 별칭으로 시작할 때만 채팅에 한 줄).
  - 받으면 `#spOk mb 1` · `#spOn mb 1`. 그 보스의 경기장 청크를 고정하고, 경기장이 지어질 때까지 기다린다.
  - 홍련: 플레이어를 경기장 시작 자리 **880.5 201 31.5 (yaw 180)** 로 옮기고 CS0 부터 시작한다. CS0 은 점프를 20틱 누르고 있으면 마지막 부분(착지한 뒤)으로 간다.
  - 라이덴: 시작 자리는 **280.5 201 463.5 (yaw 180)** 이고 라이덴은 일심정토의 가운데 280.5 201 440.5 에 선다. 창을 바로 잡는 20틱 뒤에 싸운다. 장면 e 가 도는 동안에는(`#stOn st` 1) 그 20틱이 시작되지 않는다.
  - 옮길 때는 화면이 잠깐 가려지고 소리가 난다. 이미 검은 화면 아래라면 먼저 `#tpQ mb` 를 1 로 두면 둘 다 없다(한 번 쓰이고 지워진다: `mboss/tp_quiet`).
- 라이덴전의 끝: 체력은 최대의 60 % 아래로 내려가지 않는다(`boss/raiden/core/floor`; 넘치는 피해는 버린다). 닿은 틱에 `core/yield/start`: 하던 것을 모두 거두고 더는 다치지 않는다. 4틱에 창이 하늘로 튕기고 22틱에 무릎이 땅에 닿는다.
  이야기 속이면(`#flBs fl` 1) 70틱에 `flow/door/fade` 가 화면을 어둡게 한다. 90틱에 `core/over`: 시험이면 `mboss/test/end`, 이야기 속이면 `flow/door/won`, 그 밖에는 `mboss/cleanup`. 처치로 치지 않으므로 `flow/on_clear` 는 불리지 않는다.
- 시험 별칭:
  - `/function rlk:boss/test/special {id:"scarlet"}` · `{id:"raiden"}`: 위와 같고, 받으면 `#mbTest mb 1`. 거절하면 이유를 채팅에 적는다(`mboss/test/refused`).
  - `boss/test/kill`: 남은 체력만큼 진짜 타격. 홍련은 엔딩(1418틱 + 꼬리 34틱, 사망 연출 1454틱)을 거쳐 `flow/on_clear` 까지 간다. 라이덴은 60 % 에서 멎지 않고 뒤로 넘어진다(80틱). 60 % 의 끝을 보려면 시험 번호 60 이다.
  - `boss/test/pattern {id:…}` · 라이덴: 1 큰 걸음 베기 · 2 되돌려 베기 · 3 길어지는 찌르기 · 4 물레(42 다섯 번 · 43 셋째 뒤에 쉼) · 5 쓰러지는 창 · 6 발목 베기(62 두 번) · 7 끌고 달려오기 · 8 막고 한 번씩 · 19 그로기 · 39 넉다운 · 40 스킬로 끊기 · 60 체력 60 % · 99 다음 패턴을 멈춤 / 다시.
    목록은 싸우는 중에 `{id:"help"}`.
  - `boss/test/pattern {id:…}` · 홍련(39 넉다운(아바타 반대쪽으로 날아간다) · 40 스킬 캔슬 · 41 강제 넉다운 · 35 · 36 · 44 등장 · 2페이즈 전환 · 엔딩을 도중에 건너뛰기, 번호 목록은 `{id:"help"}`) · `lock` · `abort` · `stop`(정리만).
- 정리(보상 · 훅 없음): `function rlk:mboss/cleanup`. `rlk:reset` 과 사망 뒤 `player/hook_respawn` 이 쓴다.
- 처치: 몸이 사라지면 `mboss/sp/won` → `sp/won_kill` 순서로 간다.
  - (시험이면 시험 끝 줄) → `mboss/forget` → `flow/on_clear`. 처치 제목은 레지스트리의 `winWord` 가 비어 있어 없다(11.4).
- 시험 깃발 `#mbTest` · `#mbLock mb` 은 전투가 끝나는 모든 길(처치 · 취소 · `mboss/cleanup`)의 `mboss/forget` 이 0 으로 한다.
  시험 전투가 사망이나 `rlk:reset` 으로 끝나도 다음의 진짜 시작에 남지 않는다.
- 흐름 레인이 알아야 할 점수 · 태그:
  - 엔진 점수: `#mbOn` · `#mbLive` · `#mbKilled` · `#spOn` · `#spWait` · `#spOk` · `#mbTest mb`, 홍련 단계 `#ph hr`, 라이덴 단계 `#ph rdm`(0 등장 · 1 1페이즈 · 2 무릎을 꿇음 · 11 쓰러짐)
  - 보스 몸 `@e[tag=rlk_mb_body]`: 체력 `mhpC` / `mhpM`
  - 플레이어 태그 `player` · `rlk_seen`
  - 플레이어 점수 `curHealth` · `maxHealth` · `dead` · `dthP`(사망 연출 단계 1 · 2 · 3) · `rlkLeave`
  - 저장소 `rlk:mboss cur`(진행 중인 보스 기록) · `rlk:death ret`(죽은 자리)

## 5. 흐름 훅 (`flow/`)

흐름 레인이 채웠다(무엇을 하는지는 11절). 엔진과 맵이 부르는 훅은 넷이고, 이야기의 장면과 라이덴전이 부르는 것은 그 아래의 표다. `flow/init` 은 `rlk:load` 가 `on_join` 줄 바로 앞에서 부르고, `flow/tick` 은
`rlk:tick` 이 몹 처리 바로 앞에서 부른다. `rlk:uninstall` 은 `flow/uninstall` 을 먼저 부른다.

| 훅 | 부르는 곳 | 실행자 | 하는 일(11절) |
|---|---|---|---|
| `rlk:flow/on_join` | `player/join/first`: 처음 접속했는데 이미 태그가 있음<br>`player/join/rejoin`: 다시 접속<br>`player/join/claim`: 태그를 받음(`reset_one` 뒤)<br>`rlk:load`: 리로드 때 태그 플레이어<br>네 곳 모두 홍련 전투 밖에서만(`#spOn` · `#mbLive` 가 1 이 아닐 때). 전투 중 재접속은 보스 쪽 멈춤 · 재개가 맡는다: 혼자 하는 월드를 전투 중에 저장하고 나갔다가 다시 열어도 이어진다(`mboss/main` 이 경기장의 엔티티가 읽히고 플레이어가 들어올 때까지 기다리고, 들어온 뒤 3초는 멈춰 있다: `player/join/rejoin` 의 `#mbRj mb`) | 플레이어, at @s | 맵이 없으면 대기 칸, 처음이면 스폰 공터(`flow/intro`), 다시 접속이면 있던 자리 그대로(클리어한 뒤면 다시 하기 트리거를 켬). 리로드면 아무것도. 글 표(`flow/text`)에 있으면 키 안내 `keys`(첫 공터를 깰 때까지) · `f5` · 클리어의 채팅 줄도 |
| `rlk:flow/on_death` | `player/hook_respawn`: 사망 공간의 돌아가기 판(`death/finish` → `on_respawn`) 또는 바닐라 부활(`/kill` · 공허). 세계 규칙 `immediate_respawn` 이라 클라이언트는 죽자마자 되살아나 '죽어 있는' 틱이 없을 수 있다: `player/health_tick` 이 사망 횟수(`hpDth`, deathCount)가 오른 것을 보고 같은 길(`on_respawn`)로 보낸다. 진행 중인 전투는 그 전에 `mboss/cleanup` 으로 정리된다<br>`player/death/leave`: 사망 연출 중 밖에서 되살렸고 죽은 자리를 모름 | 플레이어 | 체력 가득. 홍련전이면 경기장 입구, 싸우던 공터면 그 공터의 입구(공터를 처음부터), 그 밖은 마지막 체크포인트 |
| `rlk:flow/on_clear` | `mboss/sp/won_kill`: 엔딩이 끝나고(꽃잎으로 흩어진 뒤 남은 몸이 치워진 틱) | 서버(플레이어는 `@a[tag=player,limit=1]`) | 단계 7, 곧 다시 하기 트리거(`flow/clear/show`). 소리 · 글 · 아이템 · 버프 없음 |
| `rlk:flow/on_field_built` | `field/build/done`(맵 레인): 맵을 다 지음(처음 · 다시 짓기) | 서버 | 짓기가 건 경기장 상자 고정을 풀고, 세계 스폰 = 맵 스폰, 관문을 다시 맞추고, 이어서 일심정토를 짓고(`flow/arena/plane`), 그것까지 서면 대기 칸의 플레이어를 스폰 공터로 |

이야기의 훅. 장면이 끝나면 엔진(`tools/story/engine.py`)이 `flow/op/done_<장면>` 을 부른다. 장면 a 는 엔진이 바로 b 로 잇는다. 실행자는 적은 것 말고는 없다(서버).

| 훅 | 부르는 곳 | 하는 일(11.1절) |
|---|---|---|
| `rlk:flow/op/begin` | `flow/intro` 의 끝(플레이어로) | 문의 소용돌이를 다시 세우고(`field/door/reset`), 아직 고르지 않은 설정이 있으면 묻고, 장면 a 로 |
| `rlk:flow/op/done_b` · `done_d` | 장면 b · d 의 끝 | b: 조작이 시작되고, 장면이 남긴 홍련을 함께 걷는 홍련으로 이어받는다(`flow/cp/take`). d: 문 앞에서 SPACE 를 기다린다 |
| `rlk:flow/op/done_g` · `done_e` | 장면 g · e 의 끝 | g: 검은 화면 아래에서 일심정토로 옮겨 싸움을 연다. e: 라이덴전이 시작된 것을 적어 둔다(쓰러진 뒤에는 장면 e 의 마지막 부분부터) |
| `rlk:flow/op/resume` | `flow/on_join` · `flow/on_death` · `flow/op/tick`: 장면 a · b · d 가 끊겼을 때 | 검은 화면을 지나 그 장면을 처음부터 |
| `rlk:flow/door/enter` | `flow/door/wait`: 문 앞에서 SPACE 를 누름(플레이어로) | 처음이면 장면 g, 쓰러졌다가 다시면 바로 검은 화면 |
| `rlk:flow/door/fade` | `boss/raiden/core/yield/tick`: 라이덴이 무릎을 꿇은 지 70틱 | 화면을 18틱에 걸쳐 검게 |
| `rlk:flow/door/won` | `boss/raiden/core/over` · 라이덴의 처치(`flow/on_clear` 에서 `#flBs fl` 1) | 싸움을 접고 검은 화면 아래에서 문 앞으로. 홍련은 이제 함께 있지 않다. 이어서 `flow/door/open` 이 소용돌이를 걷고(`field/door/open`) 길을 연다 |
| `rlk:flow/door/back` | `flow/arena/back`(라이덴전에서 쓰러짐 · 취소됨) · `flow/door/fight`(시작을 받지 않음)(플레이어로) | 문 앞으로. 대화 없이 SPACE 부터 |

`on_death` 가 플레이어를 옮기지 않으면 `player/death/out` 이 플레이어를 돌려보낸다. 가는 곳은 죽은 자리이고, 모르면 경기장 시작 자리다.
흐름은 언제나 옮긴다(돌아갈 자리의 청크를 사망 연출 동안 미리 고정해 두므로 바로 옮겨진다: 11.6).
로비 · 런 실패는 없다. 그 자리는 모두 이 훅이다. 다시 하기는 트리거 `flRetry` 다(11.1).

## 6. 생성기와 빌드 순서

데이터팩 쪽은 한 번에 돌린다: `bash tools/dev/regen_all.sh`. 아래 1~18 을 순서대로 돌리되(18 은 검사만) 느린 3(`build_field.py`)은 처음부터 옆에서 함께 돌리고, 끝에 `check_mboss_pack.py` 를 돌린다.
이야기의 장면(10)과 두 보스의 모듈(5 · 7)은 리그 생성기가 만든 표를 읽는다: 리그를 고쳤으면 그쪽을 먼저 돌린다(아래 「무엇을 고치면 무엇을 다시 만드나」).

| # | 생성기 | 데이터팩 출력 | 리소스팩(`--resourcepack <RP>`) |
|---|---|---|---|
| 1 | `tools/build_mboss_core.py` | `mboss/**`(arena 제외) · `boss/test/*` | — |
| 2 | `tools/build_mboss_arena.py` | `mboss/arena/**`: 홍련의 `hr_field` 와 라이덴의 `rd_plane`(일심정토). 생김새는 `tools/mboss_arena_hr_field.py` · `tools/mboss_arena_rd_plane.py` | — |
| 3 | `tools/build_field.py` | `field/**` · `structure/field/*.nbt` · 평지 오버월드(`data/minecraft/dimension/overworld.json`) · 경기장 하늘 타임라인(`timeline/arena_sky.json`) · 빈 `flow/on_field_built`(없을 때만). 일심정토로 통하는 문과 그 둘레(`field/door/**` · `structure/field/door_*.nbt`)는 이것이 부르는 `tools/field_door.py` 의 것이다 | `tools/build_field_rp.py` · `tools/field_door_rp.py`(아래) |
| 4 | `tools/build_mboss_hr_fx.py --skip-rp` | `boss/scarlet/fx/**` · `tools/mboss_hr_fx_manifest.json` | 홍련 효과 그림 · 글꼴 `rlk:mboss_hr`(화면 덮개와 큰 그림: `tools/mboss_hr_fx_glyph.py` 와 공격의 묶음마다 하나인 `tools/mboss_hr_fx_glyph_{ult,yellow,cut,moon,ghost}.py`. 큰 그림은 아이템 그림이 아니라 여기에 더한다) |
| 5 | `tools/build_mboss_scarlet.py` | `boss/scarlet/**`(rig · fx 제외) | — |
| 6 | `tools/build_raiden_fx.py --skip-rp` | `boss/raiden/fx/**` | 글꼴 `rlk:mboss_rd`(창의 궤적 · 물의 그림) |
| 7 | `tools/build_mboss_raiden.py` | `boss/raiden/**`(rig · fx 제외) | — |
| 8 | `tools/build_story_fx.py` | `story/fx/**` | 글꼴 `rlk:op` 와 그 그림, 모델 `rlk:op/fx/*`(번개 · 검기 · 물 · 흙먼지) |
| 9 | `tools/build_story_surf.py` | `story/surf/**` | 일심정토에서 보이는 것: 하늘 · 별 · 소용돌이 · 물을 그리는 상자 `rlk:op/place`, 균열과 문의 카드 `rlk:op/rift` · `rlk:op/gate`, 물에 비친 몸 `rlk:op/mirror` · `rlk:op/mirror_leg`, `core/item` 이 읽는 셰이더 조각 `shaders/include/op_surf.glsl`(원본 `tools/op_surf.glsl`), 그 싸움터의 블록 `light_blue_stained_glass` 를 비운 모델, 몸 아래의 옅은 그림자 |
| 10 | `tools/build_story.py --strict` | `story/**`(fx · surf 제외) | — |
| 11 | `tools/build_bossbar.py` · `tools/build_balance.py` | `bossui/**` · `bal/**` | 글꼴 `rlk:bossbar`(보스의 이름 · 체력 · 게이지. 이름의 그림은 Pillow 가 있어야 만든다)와 투명한 흰 보스바 · 글꼴 `rlk:bal`(균형치). 보스의 것은 `build_player_hud.py` 의 색과 셰이더를 함께 쓴다 |
| 12 | `tools/build_combat_fx.py` | `player/def/fx/g/**` | 글꼴 `rlk:cb`(그림은 `tools/combat_fx_paint.py`), 퍼펙트 닷지의 조각 `{items,models/item,textures}/dodge/`(모양과 움직임은 `tools/combat_fx_debris.py`) |
| 13 | `tools/build_player_hud.py` | `player/hud/def` | 글꼴 `rlk:sk` · 셰이더 `core/text` · 투명한 바닐라 HUD 그림 · 관전자 메뉴(그림과 말) 지움 |
| 14 | `tools/build_skill_fx.py` | `player/sk/fx/**` | 글꼴 `rlk:skfx` |
| 15 | `tools/build_dialogue.py` | `view/talk/**`: 홍련전의 대사(`tools/mboss_scarlet/api.py`)와 이야기의 대사(`tools/talk/story.py`) | 글꼴 `rlk:talk` · `rlk:talk_n`(글자 파일 `talk.ttf`), 연꽃 · 마름모 · SPACE 자판의 그림, 글꼴의 라이선스. 셰이더의 몫은 이 파일에 있고 13 이 `core/text` 에 끼워 넣는다 |
| 16 | `tools/build_skip.py` | `view/skip/**` | 글꼴 `rlk:skip`(글자 하나 = SPACE 라는 말의 그림). 막대와 원을 그리는 셰이더의 몫은 이 파일에 있고 13 이 `core/text` 에 끼워 넣는다 |
| 17 | `tools/build_skin_room.py [--resourcepack <RP>]` | `settings/room/slide/**` · `settings/room/figs` | 스킨을 고르는 흰 방: 안감과 그 그림(이름의 글자) · 스킨 아래의 그림자 · 그것을 그리는 셰이더 조각 `shaders/include/studio.glsl`(원본 `tools/skin_studio.glsl`; `core/item` 이 읽는다) · 비운 소리 하나. 손으로 쓴 쪽과 같아야 하는 수도 견준다 |
| 18 | `tools/build_post_fx.py` (`--check` 는 검사만) | — (데이터팩이 거는 이름과 `tools/post_fx/*.py` 의 표를 견준다) | 화면 전체의 효과: `post_effect/` · `shaders/post/` · `textures/effect/` |
| — | `tools/build_intro_cards.py --resourcepack <RP>` | — | 등장 컷신의 카드 그림과 글꼴 `rlk:intro`(억새 · 대나무 · 바위 · 벚가지 · 안개 …: 표는 `tools/mboss_scarlet/intro_set.py`) |
| — | `tools/build_field_rp.py --datapack . --resourcepack <RP>` | — | 전장: 억새 · 장대 · 등불 · 벚잎의 모델과 그림, 글꼴 `rlk:field`(달 · 비석의 무늬 · 안개: 표는 `tools/field_cards.py`), 바람이 부는 `core/terrain.vsh`, 소듐의 몫인 `include/oit.glsl` 과 `pack.mcmeta` 의 `sodium` 칸 |
| — | `tools/field_door_rp.py --resourcepack <RP>` | — | 일심정토로 통하는 문: 도리이와 그 비침 · 돌 · 초 · 돌집 · 바위 · 꽃 · 뒤의 길의 모델과 그림 `{items,models/item,textures}/door/`, 글꼴 `rlk:door`(안개와 소용돌이의 빛), 문 앞의 물과 그 아래의 벽 · 밤빛 잎 · 꺼진 등불의 블록 상태. 소용돌이의 그림은 9 의 `rlk:op/gate` 다 |
| — | `node tools/build_scarlet_rig.mjs --datapack . --resourcepack <RP>` | `boss/scarlet/rig/**` · `tools/scarlet_rig_manifest.json` | 홍련 리그 모델 · 텍스처, 빛나는 몸과 진홍으로 물든 아바타를 그리는 `core/item`(원본 `tools/scarlet_item.{vsh,fsh}`) |
| — | `node tools/build_raiden_rig.mjs --datapack . --resourcepack <RP>` | `boss/raiden/rig/**` · `tools/raiden_rig_manifest.json` · `tools/raiden_blade_track.json` | 싸우는 라이덴(1페이즈)의 모델 · 텍스처 `raiden/p1`(아래의 `build_raiden.mjs --phase 1` 을 부른다) |
| — | `node tools/story/poses.mjs` | — (`tools/story/poses.json`: 장면의 동작에서 손 · 눈 · 칼끝이 틱마다 있는 자리. 10 이 읽는다) | — |
| — | `node tools/raiden/build_raiden.mjs --datapack . --resourcepack <RP>` | `raiden/**` | 라이덴의 모델 · 텍스처 `raiden/p1` · `raiden/p2` · `raiden/p3`, `core/item` 이 끼워 읽는 갑주의 셰이더 조각 `shaders/include/raiden.glsl`(원본 `tools/raiden/raiden.glsl`) |
| — | `node tools/build_player_rig.mjs --datapack . --resourcepack <RP>` | `char/motion/**` · `char/cine/**` | 스킨마다의 부품(이브는 긴 포니테일과 비녀까지) · 통째의 모습 `figure`(흰 방) · 칼 · 배우 모델 |
| — | `build_fade.py --resourcepack <RP>` · `build_blank_tex.py` | — | 화면 페이드(검은 것과 흰 것) · 사망 공간의 검은 안감과 그 화면을 고정하는 셰이더 조각 `shaders/include/room.glsl`(`core/text` 와 `core/item` 이 읽는다) · 가상 마우스 포인터의 그림(글꼴 `rlk:death`; 그리는 코드는 `pointer_paint.py`: numpy 가 있어야 한다)과 셰이더 조각 `pointer.glsl` · `pointer_paint.glsl`(`core/text` 가 읽는다) · 그 방에서 화면 구석이 어두워지지 않게 하는 `core/position_tex_color` · 그 방에서 채팅 줄의 어두운 띠를 빼는 `core/gui.vsh` · 투명 텍스처 |

생성기 입력:
- `tools/mboss_registry.json`: 보스 2(`scarlet` 21 · `raiden` 22) · 경기장 2(`hr_field` 5 · `rd_plane` 6)
- `tools/field_terrain.py` · `tools/build_field.py` · `tools/field_door.py`: 맵(골짜기 · 공터 · 관문 · 일심정토로 통하는 문 · 하늘 시계 · 맵 지점), 설계는 `tools/dev/plan/split/map.md`
- `tools/mboss_scarlet/*`: 홍련 모듈
- `tools/mboss_raiden/*`: 라이덴 모듈. 패턴의 틱 · 세기 · 빈틈 · 고르는 무게의 표는 `api.py`(`--table` 이 타격의 틱을 찍고 `--check` 가 표를 검사하고 리그의 목록과 견준다), 동작은 `tools/raiden/clips/*.mjs`(`node tools/raiden/raiden_clips.mjs --check`)
- `tools/story/`: 이야기의 장면(11.12절). `scene_*.py`(장면의 대본) · `engine.py`(대본의 말과 엔진) · `api.py`(자리 · 길이 · 태그의 약속) · `clips/*.json` 과 `a.json` · `b1.json` · `b2.json`(약속과 재어 둔 자리). 장면의 동작은 아바타 `tools/player_motion/cine/op_*.mjs`, 홍련 `tools/scarlet_op_*.mjs`, 라이덴 `tools/raiden/clips/op_*.mjs`
- `tools/op_fx/`: 장면의 효과(그림 · 모양 · 움직임). 쓰는 법의 표는 `tools/build_story_fx.py` 의 머리에 있다
- `tools/player_motion/avatar/moves.mjs`(아바타의 동작 · 궤적) · `skills_cut.mjs` · `skills_kick.mjs`(베타 스킬과 넉다운의 동작) · `skills_burst.mjs`(버스트 스킬의 동작) · `beat/`(퍼펙트 패링 · 닷지; `ways.py` 가 뒤로 넘는 `pdodge` 에서 앞 · 왼쪽 · 오른쪽을 만든다: `pdodge` 를 고치면 다시 돌린다) · `cine/`(컷신 배우) · `hair.mjs` · `avatar/hair_play.mjs`(이브의 포니테일의 뼈와 흔들림: 모든 동작에 저절로 붙는다) · `hair_look.mjs`(포니테일과 비녀의 생김새): 스킨 셋(`cine/skin/`: 그림과 표 `skins.json`)이 같은 동작을 쓴다. 아바타 설계는 `tools/dev/plan/split/avatar.md`
- `tools/post_fx/`: 화면 전체의 효과(효과마다 `.fsh`, 표 `*.py`, 함께 쓰는 식 `fx.glsl` · `clock.glsl` · 공간 참의 셋이 쓰는 `ult.glsl`). 표의 `inputs` 의 차례는 셰이더의 `SamplerInfo` 에 적은 vec2 의 차례와 같아야 한다. 게임 없이 보기: `tools/dev/postfx_sheet.py`
- `tools/talk/`: 대사의 글꼴(Noto Sans KR SemiBold 에서 쓰는 글자만 남긴 `talk.ttf`, 글자의 너비 `advance.json`, 라이선스 `OFL.txt`). 만든 도구는 `make_font.py`(손으로, 글자가 모자랄 때만). `story.py` 는 이야기의 대사와 말하는 사람의 표(11.4절)
- `tools/scarlet_clips.mjs`(홍련의 전투 동작) · `tools/scarlet_cine.mjs`(컷신 동작): 쓰는 법과 규칙, 칼 궤적 · 이펙트의 설계는 `tools/dev/plan/split/scarlet_motion.md`
- `tools/raiden/`: 라이덴의 모델과 동작(부품마다의 모듈 · 뼈대 · 칠하는 도구 · 게임 없이 보는 화면). 쓰는 법은 그 폴더의 `README.md`, 설계는 `tools/dev/plan/raiden/design.md`, 1페이즈의 몸과 동작은 `tools/dev/plan/raiden/motion.md`

무엇을 고치면 무엇을 다시 만드나. 리그 생성기 셋은 `regen_all.sh` 밖이다. 리소스팩에도 쓰므로 `<RP>` 에는 풀어 둔 리소스팩의 사본을 준다. 동작만 고쳤으면 리소스팩의 내용은 그대로다.

| 고친 것 | 돌리는 차례 |
|---|---|
| 아바타 · 컷신 배우: `tools/player_motion/**` · `tools/player_sword.mjs` · `tools/build_player_*.mjs` | `build_player_rig.mjs`(약 40초) → 장면의 동작(`cine/op_*`)이면 `node tools/story/poses.mjs` → `regen_all.sh` |
| 홍련: `tools/scarlet_{clips,cine,pose,retarget,geometry}.mjs` · `tools/scarlet_op*.mjs` | `build_scarlet_rig.mjs`(몇 분) → `build_player_rig.mjs` → `node tools/story/poses.mjs` → `regen_all.sh`. 이 순서를 지킨다: 컷신의 배우는 홍련 리그가 쓰는 `tools/dev/sim/hr/cine/her_tracks.json` 을 읽고, 칼 궤적과 신호의 자리는 `tools/scarlet_blade_track.json` 에서 나온다 |
| 라이덴: `tools/raiden/clips/**` · `tools/raiden/raiden_{pose,clips,parts,p1_body,spear}.mjs` | `build_raiden_rig.mjs`(몇 분) → `node tools/story/poses.mjs` → `regen_all.sh`. 창의 궤적과 닿는 자리는 `tools/raiden_blade_track.json` 에서 나온다 |
| 라이덴의 패턴의 수: `tools/mboss_raiden/api.py` | 동작의 길이나 타격의 틱이 바뀌면 `build_raiden_rig.mjs` 부터, 아니면 `build_mboss_raiden.py` 만 |
| 장면의 대본: `tools/story/scene_*.py` · `engine.py` | `build_story.py --strict` 만(한 장면만은 `--only b`) |
| 장면의 효과 `tools/op_fx/` · 일심정토의 하늘과 물 `tools/op_surf.glsl` | `build_story_fx.py` · `build_story_surf.py` 를 `--resourcepack <RP>` 와 함께 |
| 맵과 문: `tools/field_terrain.py` · `tools/build_field.py` · `tools/field_door.py` | `build_field.py`(느리다) → 검사 `tools/field_check.py`. 억새와 등불의 모델은 `build_field_rp.py`, 문의 것은 `field_door_rp.py` 를 `--resourcepack <RP>` 와 함께 |
| 화면 효과: `tools/post_fx/` | `build_post_fx.py --resourcepack <RP>` → `regen_all.sh`(장면과 홍련의 모듈이 이 표의 이름과 길이를 읽는다) |
| 대사: `tools/talk/story.py` · `tools/mboss_scarlet/api.py` | `build_dialogue.py`(11.4절) |

모델 · 텍스처가 바뀌면 리소스팩도 새 판으로 낸다. 이전 리소스팩의 사본에 아바타 · 홍련 · 라이덴의 리그와 효과, 이야기의 효과와 일심정토, 전장과 문, 패링과 예고, 사망 화면, 흰 방, HUD, 스킬 이펙트, 대사, 화면 효과, 등장 컷신의 카드 생성기를 돌리고, 도장과 버전 기록을 올려 zip 으로 묶고, 바뀐 파일을 찍는다(몇 분):

```bash
bash tools/dev/rp_release.sh <풀어 둔 이전 리소스팩> <도장, 예: 12-23> '<한 줄 설명>' <나올 zip>
```

생성기 다음에 `tools/dev/rp_trim.py` 가 데이터팩이 쓰지 않는 파일을 지우고, `tools/dev/rplint.py` 가 검사한다. 어느 쪽이든 문제를 찾으면 멈추고 zip 을 만들지 않는다.
리소스팩은 저장소에 없다. 마지막으로 보낸 zip 이 정본이고 다음 판은 그것에서 만든다. 폴더와 글꼴의 표, 만드는 도구가 없는 그림, 규칙: `tools/dev/rp_README.md`(zip 안의 README 도 이것이다).

## 7. 게이트 (팩 루트 `scarlet/` 에서)

1. `bash tools/dev/regen_all.sh` 가 `failures: 0` 을 낸다. 커밋 뒤 한 번 더 돌리면 `git status --short` 가 비어 있다.
2. `python3 tools/check_mboss_pack.py` 가 `0 problem(s)` 를 낸다.
3. `python3 tools/dev/sim/check_refs.py .` 에서 끊긴 호출이 0 이다. 남는 18줄은 모두 매크로가 만드는 id 의 앞부분이다(`function rlk:x/$(…)`):
   - `char/cine/c/`
   - `view/talk/l/`(대사: 홍련전의 `boss/scarlet/fx/hud/line` 과 길의 수업 `flow/ls/say`) · `settings/room/slide/`(흰 방의 스킨 넘기기)
   - `player/sk/fx/wv_`(베타 스킬의 검기) · `boss/scarlet/fx/e/gl/k/`(홍련 이펙트의 글리프 카드)
   - `story/`(이야기의 장면: `story/run` 의 두 줄과 `flow/door/has`) · `story/fx/e/{arcs_,clash_,rage_,rage_out_,splash_}`(장면의 효과)
   - `field/build/{s,fl}/`(맵 레인)
   - `raiden/p`(라이덴의 모델 세우기: `raiden/show` 의 두 줄)
4. grep 검사: 지운 폴더로 가는 호출이 없다. `tick` · `load` 에서 닿는 원소 · 원신의 에너지(입자) · 골드 · 경험치 · 아이템 보상 로직이 없다.
5. `RLK_DEV=<개발 폴더> bash tools/dev/loadcheck.sh . <tag>` 가 `0 function load failure(s)` 를 낸다. 로그에 `Couldn't load tag` 가 없다.
   서버 준비는 `roguelike/README.md` 0-8 을 본다.
6. 실제 서버 + 머리 없는 플레이어 `Bot` 으로 돌린다(`tools/dev/prof/README.md`). 팩 복사본은 `bash tools/dev/prof/flow_copy.sh . <복사본> 2680`
   (흐름 표시 줄 + 최대 체력 10배: 봇은 클릭만 하고 패링 · 닷지를 하지 않는다). 두 스크립트 모두 먼저 맵이 다 지어지기를 기다린다(`until … #fieldBuilt field 1`; 짓는 동안의 시험 시작은 거절된다).
   새 월드는 맵이 서면 흰 방과 장면 a 로 가므로(11.1절), 스크립트는 먼저 `flow/test/story {s:4}` 로 설정과 오프닝을 지나 길의 처음에서 시작한다. 두 스크립트를 쓴다:
   - `tools/dev/prof/s_scarlet.txt`: 접속 → 시험 시작 → CS0 건너뛰기 → 1500틱 전투 → `boss/test/kill` → 엔딩 → `flow/on_clear` → 다시 시작해
     바닐라 사망(`/kill`; 봇은 바로 부활)
   - `tools/dev/prof/s_scarlet_death.txt`: 전투 중 `player/die` → 사망 공간 → 「돌아가기」 → `/reload`

   통과: 로그에 오류 · `Failed` · 예외가 없고, 사망 뒤(「돌아가기」 · 바닐라 부활 · `/reload` 뒤 모두) `dthP 0`(새 월드의 바닐라 사망 뒤에는 값 없음) · `dead 0` ·
   `curHealth` = `maxHealth` · 아바타 하나(`execute if entity @e[tag=rlk_av]` → `Count: 1`)와 그 위의 리그(`@e[tag=rlk_pm]` → `Count: 11`, 이브면 14) ·
   전투가 접힘(`#mbOn` · `#mbLive` · `#spOn` 0).
7. 홍련전 앞의 흐름(이야기의 장면과 라이덴전은 시험 명령으로 지나간다): `tools/dev/prof/s_flow_a.txt` → `s_flow_b.txt` → `s_flow_c.txt` → `s_flow_d.txt`(팩 복사본은
   `tools/dev/prof/flow_copy.sh`, 체력은 그대로; 방법은 `tools/dev/prof/README.md`). 맵 짓기 대기(그동안 시험 시작 거절) → 스폰 →
   공터 1 ~ 4(관문 · 몹 · 추격 좀비의 예고 타격 · 패링 · 닷지 · 공터 사망) → 경기장 입장 → 홍련전 사망 → 다시 입장 → `boss/test/kill` →
   클리어 → 다시 하기 트리거 둘 → 시험 명령 · 다시 짓기 · `/reload` → 공터 · 홍련전의 바닐라 사망(`/kill`) → 공터 · 홍련전 중의 맵 다시 짓기
   (`rlk:field/build/start` 바로). 로그에 오류 · `Serialization errors` 가 없어야 한다.
   네 스크립트는 이야기가 없던 흐름의 것이다: 새 월드의 흰 방 · 오프닝을 모르고, 공터 4 뒤에 바로 경기장 틈이 열린다고 본다(지금은 문과 라이덴전이 먼저다). 지금 흐름을 처음부터 끝까지 보는 것은 9 의 `test_way.py` 다.
8. 스킬 · 에너지 · 넉다운(시뮬레이터, 저마다 1 ~ 2분): `PYTHONDONTWRITEBYTECODE=1 python3 tools/dev/sim/sk/test_skill.py .`(베타) · `… test_burst.py .`(버스트) · `… test_input.py .`(입력) · `… test_diff.py .`(난이도 넷의 모든 수) 가 `FAIL` 없이 끝난다. 부분의 이름을 붙이면
   그 부분만 돌아 한꺼번에 돌릴 수 있다(`skills.md` 9절).
   홍련 쪽의 반응(끊기 · 넉다운 · 게이지 · 타격의 세기)은 `tools/dev/sim/hr/tests/test_skill_target.py`(`tools/dev/sim/README.md`).
   게이지와 스킬 안내는 `… tools/dev/sim/sk/test_hud.py . [<풀어 둔 리소스팩>]`(20초), 보스의 체력바 · 게이지 · 균형치 줄은 `… tools/dev/sim/sk/test_bar.py . [<풀어 둔 리소스팩>]`(몇 초), 대사 표시는 `… tools/dev/sim/sk/test_talk.py . [<풀어 둔 리소스팩>]`(몇 초): 줄마다 무엇이 어디에 얼마나 진하게 보이는지를 틱마다 본다.
   설정과 스킨을 고르는 흰 방은 `… tools/dev/sim/sk/test_room.py . [<풀어 둔 리소스팩>]`(몇 초): 누르고 있기 · 돌리기 · 넘기기 · 나가는 모든 길, 스킨마다의 리그와 배우.
   퍼펙트 닷지의 느린 화면은 `… tools/dev/sim/sk/test_beat.py .`, 가는 쪽과 거리 · 대미지 숫자가 뜨지 않는 것 · 패링 소리의 크기는 `… tools/dev/sim/sk/test_dodge.py .`(1분 안팎)이 본다.
   컷신의 건너뛰기 표시는 `… tools/dev/sim/sk/test_skip.py . [<풀어 둔 리소스팩>]`(몇 초): 누르기 · 놓기 · 장면의 끝 · `/reload` 마다 클라이언트가 받는 보스바의 색과 차례를 틱마다 본다.
9. 이야기(시뮬레이터; 마지막 줄이 `n/n` 이고 `FAIL` 이 없어야 한다. 부분의 이름을 붙이면 그 부분만 돈다):
   - `… tools/dev/sim/story/test_story.py . [static scenes skip breaks slow] [--only a,b,d,g,e]`: 장면 다섯을 `rlk:tick` 통째로 돌린다(부분마다 1분 안쪽). 부르는 함수가 다 있고 팩의 파일이 생성기의 것과 같은지(`static`),
     카메라 · 잠금 · 사람마다 몸 하나 · 장면이 바뀌는 틱에 미끄러지지 않는 것 · 틱마다의 명령 수 · 조작으로 돌아오는 길(`scenes`), 건너뛰기(`skip`), 장면 중의 `/reload` · 나갔다 옴 · 사망 · 둘째 플레이어 · `rlk:reset`(`breaks`), 땅이 늦게 읽히는 때(`slow`).
   - `… tools/dev/sim/story/test_way.py . [new full road cp lessons gate breaks old jumps]`: 팩 전체를 새 세계의 첫 틱부터 돌린다. 맵 짓기 · 흰 방 · 난이도 · 장면 a · b(`new` `full`), 공터 넷(`road`), 함께 걷는 홍련(`cp`), 길의 수업(`lessons`),
     문 · 라이덴전 · 돌아오는 길 · 홍련의 경기장(`gate`), 모든 걸음에서의 모든 끊김(`breaks`), 이야기가 없던 세계(`old`), 시험 명령(`jumps`). 맵의 구조물을 읽으므로 numpy 가 있어야 한다(20초). `breaks` 하나가 10분을 넘으므로 나머지와 나누어 돌린다.
10. 라이덴전(시뮬레이터; `n ok, 0 fail` 로 끝나야 한다. 부분마다 1분 30초 안쪽이고, `still:step,back` 처럼 패턴을 고를 수 있다):
   - `… tools/dev/sim/rai/test_static.py . [<풀어 둔 리소스팩>]`: 표 · 리그의 목록 · 부르는 이름 · 화면의 글.
   - `… tools/dev/sim/rai/test_p1.py . [still parry miss tier dodge walk start block free floor cost]`: 패턴을 하나씩. 타격의 틱 · 별과 세는 소리 · 피해 · 막고 피한 결과 · 빈틈 · 명령 수. 기대하는 값은 설계(`design.md` 4.3절)를 보고 시험이 따로 적어 둔 표다.
   - `… tools/dev/sim/rai/test_cut.py . [skill down groggy floor death leave abort reload uninstall next kill]`: 패턴이 끊기는 모든 길. 끊긴 뒤에 판정 · 이펙트 · 예약이 남지 않는다.
   - `… tools/dev/sim/rai/test_bots.py . [perfect average greedy far pick]`: 흉내 낸 플레이어와 90초씩. 고르는 규칙과 60 % 까지 걸리는 때를 본다.
   동작 자체는 `node tools/raiden/raiden_clips.mjs --check`(팔의 길이 · 발 · 몸을 지나는 창).

## 8. 몹

몹 공통층 `mob/**` 는 남았다: 체력 스코어 · 머리 위 체력바 · 경직 · 넉백 · 클릭 방패 · 바닐라 피격 막기.
커스텀 몹층(`cm/`: 연결 엔티티 · 리그 · 공격 · 1~3챕터 몹)은 엔진에서 깔끔하게 떼어 낼 수 없어 지웠다. 몹 생성기가 마련할 것:

- 몹은 `rlk_mob` 태그의 생명체다. 경기장 · 필드 상자(`tick` 의 몹 상자) 안에 있어야 한다. 처음 틱에 `mob/setup` 을 거친다(체력 `mhp0` → `mhpM` · `mhpC`).
- 플레이어 공격은 `combat/on_attack` → `request` → `hit_tick` → `strike` → `apply` 가 처리한다. 그로기 · 경직 · 넉백은 공통층이다. 베타 · 버스트 스킬에 맞으면 `mob/sk_react` 가 치던 것을 끊고(`flTk` −20) 넉다운시킨다(`mob/kd/*`: `skills.md` 8절). 균형치를 깎으려면 몹 쪽에서 `bal/hit` 을 부른다.
- 몹이 플레이어를 때릴 때:
  - 먼저 피해 문맥을 채운다: 공격자에 `rlk_hc_atk` 태그, `#hcK tmp`(공격 종류 1 근접 · 2 투사체 · 3 범위), `#hcC tmp`(등급 0 일반 · 1 정예 · 2 보스).
    `player/def/judge` 가 이것으로 패링 · 닷지를 판정한다.
  - 그 다음 `#cmDmg tmp`(원피해) · `#cmKB tmp`(넉백, 원천 표식 `rlk_plkb_source`)를 채우고, 플레이어로 `player/hit_in` 을 부른다.
  - 넘어뜨리는 강한 타격이면 부르기 전에 `#hitStr sk` 를 1(슈퍼아머까지 깨면 2)로 둔다. `player/hit_in` 이 쓰고 0 으로 되돌린다.
- 박자(퍼펙트 패링 · 닷지)가 세계를 멈춘 틱(`#btHold cb 1`)에는 몹 타이머를 멈춘다. 디스플레이로 만든 몹이라면 부품에 태그 `rlk_mb_aux` 를
  붙이고 끝나는 때의 도장을 적는다(3.3절): 퍼펙트 닷지의 느린 화면에서 함께 느려진다.
- 조작법을 알려 주는 홍련의 말(지금은 표가 비어 있다: 11.4)은 길과 공터에서만 뜬다. 보스전 안은 팁 금지다.
- 지금 공터의 몹은 흐름의 자리 표시 몹(바닐라 좀비 · 대본대로 베는 수련 검객)이다(11.3). 이 규칙대로 피해 문맥을 채워 때린다.

## 9. 사용자 규칙 (`roguelike/README.md` 0-6 중 이 팩에 닿는 것, 모두 지킨다)

- 생성된 출력은 손으로 고치지 않는다(생성기 수정 → 재생성).
- 소리는 바닐라 소리만 쓴다.
- `scoreboard players add/remove` 에 음수 리터럴을 쓰지 않는다(26.3 은 그 함수 전체를 읽지 않는다).
- 리소스 id 는 소문자 `[a-z0-9_.-/]` 만 쓴다. 글꼴 비트맵 셀은 256 × 256 px 이하. 텍스트 컴포넌트마다 `font` 를 적는다.
- `summon` 은 execute 의 회전을 물려받지 않는다(방향은 소환 뒤 tp/facing 으로 준다).
- 글자를 지어 넣지 않는다(12-23): 화면 · 채팅 · 세계 · 아이템에 글이 뜨지 않는다. 남는 것은 이야기의 대사(사용자의 대본 그대로)와 그 위의 이름, 홍련전의 대사(원작의 글 그대로 23줄; 사용자: 「컷신 대사가 안나옴」)와 그 위의 이름 「홍련」(사용자: 「홍련이 말한다는 것도 좀 써놓고」), 보스의 이름, 문 앞의 SPACE 그림, 사망 화면의 제목과 버튼(사용자: 「사망 화면 글자도 살려」), 설정의 글과 스킨의 이름(사용자 12-24: 11.10), 숫자(몹의 체력 · 맵 짓기의 %),
  사용자가 달라고 한 HUD 의 이름표뿐이다. 글은 사용자가 정해 준 그대로만 11.4 의 자리에 넣는다. 손으로 치는 시험 · 도움말 · 개발자 명령의 출력은 예외다.
- 팁 금지: 글을 넣게 되어도 보스전 화면의 글자는 이름 · 단계 제목 · 패턴 이름 · 대사 · 숫자 · 실제 게임 문구 · 즉사기 경고 · 시스템 안내만.
- 텔레그래프 규칙, 바닥 아래로 내려가지 않기, 블록 속 텔레포트 금지, 디스플레이 NBT 는 자세를 주는 틱에 쓰기(0-6 원문).
  공터의 자리 표시 몹도 지킨다: 모든 타격은 19틱 전부터 조용한 예고(11.3; 추격 좀비도 바닐라 근접이 아니라 멈춰 서서 같은 박자로 벤다).
- 사용자에게 하는 말은 모두 한국어 존댓말로, 짧게 한다(12-22).
- 모델 이름 · ID 는 커밋 · 코드 · 문서 어디에도 쓰지 않는다. `wip/*` 가지는 push 하지 않는다.

## 10. 열린 항목

- 라이덴전은 1페이즈(100 ~ 60 %)뿐이다. 60 % 에서 무릎을 꿇으면 끝나고 문 앞으로 돌아온다. 2 · 3페이즈와 페이즈가 바뀌는 연출은 설계(`tools/dev/plan/raiden/design.md`)와 서 있는 모델(11.11절)만 있고 싸움은 없다.
- 라이덴전의 세기와 길이는 흉내 낸 플레이어로만 쟀다(`tools/dev/sim/rai/test_bots.py`: 보통 난이도, 평타만). 다 막고 피하면 약 40초, 사람 같은 손은 약 57초에 60 % 에 닿는다. 스킬을 쓰는 싸움과 다른 난이도는 재지 않았다.
- 길의 수업(`flow/ls/**`)은 움직이지만 표가 비어 있어 아무 말도 뜨지 않는다. 줄은 사용자가 준다(사용자 12-25: 「조작법 대사 직접 줄게. 다른 거 먼저 작업해」). 넣는 법은 11.4절.
- 이야기의 장면과 싸움은 시뮬레이터(7절 9 · 10)와 진짜 클라이언트로 찍은 화면으로 보았다. 실제 서버의 봇 스크립트(`tools/dev/prof/s_*.txt`)는 설정 · 오프닝 · 라이덴전을 시험 명령으로 지나가므로 그 부분은 보지 않는다(7절 6 · 7).
- 흐름(11절):
  - 공터의 몹은 자리 표시 몹이다(바닐라 좀비 · 대본대로 베는 수련 검객). 몹 생성기가 생기면 `flow/zone/k/*` 만 바꾼다. 추격 좀비는
    가까이 오면 멈춰 서서(AI 끔) 한 번에 하나씩 벤다. 멈춘 몹에는 바닐라 밀치기가 없어 잠깐 겹쳐 설 수 있다(`flow/tr/ch_side` 가 옆으로 떼어 놓음).
  - 혼자 하는 팩: 흐름 · 하늘 고리는 `player` 태그 한 명만 본다. 진행은 월드에 하나라, 새 플레이어가 태그를 받아도 이어진다. 태그는 가진 이가 없고 접속한 이가 한 명뿐일 때 그에게 간다(`player/join/claim`).
    태그를 가진 이가 둘이 되면 둘 다 태그를 잃고, 걸려 있던 장면 · 검은 화면 · 사망 공간 · 시점이 풀린다(`player/join/two`). 한 명만 남으면 그가 이어 간다.
  - 마인크래프트의 난이도가 평화로움이면 흐름이 매 틱 보통으로 바꾼다(좀비와 홍련의 몸이 사라지지 않게). 쉬움 · 보통 · 어려움은 그대로 둔다. 이 게임의 난이도(3.4절)와는 다른 것이다.
  - 홍련전의 진홍 · 검정 하늘은 진짜 클라이언트(`tools/dev/client/`)로 보았다(12-22d). 사람이 플레이하며 본 것은 아직 아니다.
  - 공터와 화살표에는 글자가 없다(11.4). 넣을 글은 사용자가 정한다.
  - 흐름 밖에서 먼 곳으로 `/tp` 하면 시점 시스템이 아바타를 새로 만든다(11.6: 흐름의 이동은 `flow/go` 로 피한다). 옛 마네킹은 읽히지 않은
    청크에 남지만, 그 청크가 다시 읽히는 틱에 `view/tick` 맨 앞이 지운다(번호 `avId` 가 지금 것과 다름; 아바타는 늘 하나).
- A6 훅 `#a6q` 은 아무것도 하지 않는다.
- 베타 · 버스트 스킬이 생긴 뒤의 홍련전의 균형(체력 · 피해, 스킬의 계수, 템페스트의 회복)은 다시 맞추지 않았다. 12-24g 의 난이도 넷도 사용자가 정한 %대로 넣은 것이고, 이기는 비율과 싸움의 길이는 재지 않았다. `hrfair`(`tools/dev/sim/hr/review/bal/`)로 잰다.
- 몹 생성기가 없다(8절). 튜토리얼 몹은 지금 흐름의 자리 표시 몹이다(11.3).
- 스킨은 라피 · 2B · 이브 셋이다(고르기: 11.10절). 하나를 더하려면 `tools/player_motion/cine/skin/` 에 그림과 `skins.json` 의 한 줄, 비녀의 자리(`tools/player_motion/hair_look.mjs` 의 `LOCK`), `char/load_cur` 와 `settings/room/ui_draw` 의 한 줄(다르면 `build_skin_room.py` 가 멈춘다).
- 리소스팩에는 12-23e 부터 이 게임이 쓰는 것만 있다(6절 `rp_trim.py`). 데이터팩이 이름을 부르면 남으므로, 흐름이 부르지 않는 시험 함수만 쓰는 킷의 그림도 들어 있다.
- `tools/dev/plan/` 과 홍련 스위트 `tools/dev/sim/hr/` 는 `roguelike/` 에서 옮긴 문서 · 시험 도구다. `hr/` 는 고정 스탯 · 물리 타격에 맞춰 다시 보지
  않았고, 몇 스위트는 `roguelike/` 의 파일이 있어야 돈다(`tools/dev/sim/README.md`).
- `tools/mboss_scarlet/api.py` 의 단계별 파일 소유 표(`_OWN_FILES` · `FILES_9_1`)는 개발 기록이다. 지운 경로(`items/` · `player/hr_moon` …)를 그대로 적고 있다.
- 시험 봇 `tools/dev/prof/bot.py` 의 `swapf`(F 키)는 이제 패링을 누른다(26.3 의 player_action 7). 다만 공격에 맞춰 패링 · 닷지하는 봇
  스크립트는 아직 없어서, 실제 고정 스탯으로 끝까지 싸우는 균형 확인은 하지 않았다(공터의 수련 검객에는 `flow_copy.sh` 의 도우미가
  신호에 맞춰 패링 · 닷지를 부른다: 7절 7). 봇은 바닐라 사망에 바로 부활을 보낸다(`immediate_respawn` 의 클라이언트처럼).

## 11. 흐름 (`flow/`, 손)

### 11.1 한 판

진행은 두 점수가 함께 적는다: 단계 `#flSt fl`(공터 · 경기장)과 이야기의 걸음 `#flSy fl`(오프닝 · 길 · 문 · 라이덴전). 값의 뜻은 11.5절, 장면은 11.12절이다.

1. 로드(`flow/init`, 멱등): 목표 `fl` · `flTk` · `flGn` · 트리거 `flRetry`, 글 표(`flow/text`, 지금은 빈 표), 수업의 표(`flow/ls/table`, 지금은 빈 표), 맵(`field/init`), 세계 규칙.
   맵이 없으면(처음 · 실패) 맵 짓기를 시작한다.
   - 세계 규칙(26.3 이름, 서버에서 확인): `fire_spread_radius_around_player 0` · `mob_griefing false` · `mob_drops false` ·
     `immediate_respawn true` · `show_death_messages false` · `respawn_radius 0` · `keep_inventory true`. 시간 · 날씨 · 자연 스폰은 맵 레인의 `field/init` 이 끈다.
     바로 부활하는 바닐라 사망(`/kill` · 공허)도 사망으로 잡는다(5절 `on_death`: `player/health_tick` 의 사망 횟수).
   - 마인크래프트의 난이도가 평화로움이면 보통으로(자리 표시 몹이 좀비라 평화로움에서는 바로 사라진다). 노는 중에 바꿔도 그 틱에 되돌린다(`flow/tick`).
2. 접속(`on_join`): 맵을 짓는 동안에는 스폰 위 하늘의 배리어 칸(899..903 × 259..264 × 600..604)에서 기다린다(`flow/hold/*`: 체력 가득,
   액션바에 짓기 전체의 진행 숫자 하나 「37%」). 골짜기와 홍련의 경기장이 서면(`on_field_built`) 이어서 일심정토를 짓고(`flow/arena/plane`, 34조각), 그것까지 서면 칸을 걷고 스폰 공터로.
   짓기가 실패로 끝나면(`#fieldPhase field 4`) 5초 뒤 스스로 처음부터 다시 짓는다. 짓는 동안에는 보스전이 없다:
   엔진이 시작을 거절하고(4절), 대기를 시작할 때(`flow/hold/start`) 돌고 있던 전투는 접는다.
   - 이미 지어진 맵을 누가 `rlk:field/build/start` 로 바로 다시 짓기 시작하면, 다음 틱에 흐름이 알아채(`flow/rebuild_seen`: 맵이 지어지지 않았는데
     플레이어가 자리에 서 있음) 시험 `flow/test/rebuild` 와 같이 정리한다: 홍련전 · 공터를 접고 자리 표시 몹을 허수아비까지 모두 지우고
     (읽히지 않은 청크의 것은 다시 읽히는 틱에) 대기 칸으로.
     다 지어지면 처음처럼 스폰 공터(진행도 처음부터).
3. 스폰 공터 Z0(`flow/intro`): 진행을 처음으로, 상태 · 체력도 처음대로(`player/reset_one`; 스킨은 그대로), 모험 모드(크리에이티브만 그대로), 맵 스폰(901.5 201 602.5, 골짜기 쪽)에
   세우고 부활 자리도 거기로. 끝에 이야기의 처음(`flow/op/begin`)을 부른다. `rlk:reset`(11.9)도 끝에 이것을 부른다.
   스폰에서 5칸 앞의 쓰러지지 않는 허수아비는 오프닝이 끝나고 몸이 스폰에서 14칸 넘게 떠난 뒤에 선다(`flow/zone/dm`).
4. 처음 한 번의 설정(이야기 1, `flow/op/ask`): 30틱 뒤 스킨을 고르는 흰 방(11.10)이 저절로 열린다. 나오면 20틱 뒤 난이도의 줄이 채팅에 뜨고, 고를 때까지 10초마다 다시 뜬다(채팅창을 열고 글을 누른다).
   고른 뒤에는 채팅창을 닫은 것이 보이는 대로(보는 쪽이 바뀌거나 키가 눌림), 보이지 않으면 5초 뒤에 화면이 12틱에 걸쳐 검어진다. 이 세계에서 이미 물은 것(`#opSk` · `#opLv opt`)은 다시 묻지 않는다.
5. 오프닝(이야기 2 · 3): 장면 a(일심정토에서 눈을 뜬다)에 이어 장면 b(길의 처음). 일심정토로 옮기는 것은 검은 화면 아래에서 한다(11.6). 장면 b 가 끝나면 카메라가 플레이 시점으로 그대로 이어지고 바로 움직인다(901.01 201 593.01).
   장면이 끊기면(사망 · 나갔다 옴) 검은 화면을 지나 그 장면을 처음부터 다시 돌린다(`flow/op/resume`). `/reload` 는 엔진이 스스로 그 장면을 처음부터 돌린다.
6. 길(이야기 4): 장면 b 에 섰던 홍련이 그대로 함께 걷는다(`flow/cp/**`). 두 칸 옆에서 나란히 걷고, 처지면 달리고, 카메라 앞을 막지 않는다. 옆이 벽에 막히면 반대쪽으로 건너가거나 조금 앞장서고, 플레이어가 벽에 막혀 제자리면 함께 선다. 맞지 않고 싸우지 않으며 길과 관문을 막지 않는다. 왼 손목에 보랏빛 번개가 1 ~ 3초마다 인다.
   공터에서 싸우는 동안에는 입구 바깥에서 지켜보고, 먼 이동(`flow/go`) 뒤에는 플레이어의 곁에 바로 선다. 길과 공터의 자리마다 조작법의 수업이 있다(`flow/ls/**`; 표가 비어 있어 지금은 뜨지 않는다: 11.4).
7. 공터 Z1 ~ Z4: 몸이 공터 원(맵 `zones[n]` 의 중심 · 반지름) 안에 들어서고 그 공터의 청크가 다 읽혀 있으면 싸움이 시작된다(`flow/zone/start`):
   앞 관문 n · 뒤 관문 n − 1 을 닫고, 체크포인트 = 그 공터의 입구, 자리 표시 몹. 0.5초마다 몹을 세어 두 번 잇달아 없으면 공터를 깬다
   (`flow/zone/clear`): 관문을 열고, 체력 가득, 다음 단계. 멀리 밀려난 추격 몹은 1초마다 공터 가운데로 되돌린다.
8. 문(`flow/door/**`): Z4 를 깨면 단계 5, 체크포인트 = 일심정토로 통하는 문 앞(890.5 201 114.01). 문에는 보랏빛 소용돌이가 돌고, 그 뒤의 길과 경기장 틈(맵 `arena.gap`)은 닫혀 있다.
   - 몸이 문 앞의 길목(x 880 ~ 901, z 104 ~ 118)에 들어서면 장면 d(이야기 5: 문 앞의 대화).
   - 그 뒤(이야기 6)에는 문 가까이(x 882 ~ 899, z 98 ~ 114)에서 문 쪽을 보는 동안 SPACE 자판의 그림이 선다. 누르면 장면 g: 둘이 소용돌이로 걸어 들어가고 화면이 검어진다(`flow/door/enter`). 그림이 선 동안 스페이스는 뛰기가 아니고, 누르고 온 키는 세지 않는다.
9. 라이덴전(단계 6, `#flBs fl` 1): 검은 화면 아래에서 일심정토로 옮겨 체력 가득, `mboss/sp/start {id:"raiden"}`(`flow/door/fight`). 싸움이 선 틱에 장면 e 가 이어받고, 그것이 끝나면 싸운다.
   체력 60 % 에서 라이덴이 무릎을 꿇고 화면이 검어진다(4절). 엔진이 시작을 받지 않거나 싸움이 취소되면 문 앞으로 돌아간다(`flow/door/back`).
10. 돌아옴: 문 앞에 선다(이야기 8, 체력 가득). 홍련은 이제 함께 있지 않다. 화면이 걷히고(24틱) 1초 뒤 소용돌이가 사라지며(`flow/door/open` → `field/door/open`) 경기장 틈이 열리고 체크포인트 = 경기장 입구(맵 `arena.respawn` 880.5 201 42.5).
   여기부터(이야기 9)는 이야기가 없던 때와 같다. 접근로 Z5 는 걷기만 한다.
11. 경기장 입장(`flow/arena/enter`): 몸이 틈을 지나 경기장 안(x 878 ~ 884, z < 33)에 들어서면 단계 6, 체력 가득, 경기장 시작 자리로 옮기고
   틈을 닫은 뒤(뒤를 막음) `mboss/sp/start {id:"scarlet"}` — 경기장 확인 뒤 CS0(점프 길게 = 마지막 부분으로). 싸우는 동안은 다시 시작되지 않는다.
   엔진이 전투 없이 끝나면(취소 · `rlk:mboss/cleanup` 등; `flow/arena/watch` 가 20틱 본다) 입구로 되돌린다.
   - 예전 판으로 지은 월드의 경기장은 새 판을 넣으면 저절로 새 모습으로 바뀐다(`flow/arena/renew`: 도장이 `hr_field@2` 가 아니면 경기장만 다시 짓는다. 약 45틱, 싸우는 중에도).
12. 사망(`on_death`): 언제나 체력 가득.
   - 라이덴전: 문 앞으로(단계 5, 이야기 6). 대화 없이 SPACE 부터 다시이고, 장면 e 를 끝까지 보았으면 그 마지막 부분부터 시작한다(`#opE fl`).
   - 홍련전: 경기장 입구로(단계 5, 틈 열림, 경기장 겉모습이 진홍 · 검정이면 달로 되돌림). 다시 걸어 들어가면 CS0 부터 다시.
   - 싸우던 공터: 그 공터의 입구로. 남은 몹은 지우고 관문은 닫힌 채 — 입구가 공터 원 안이라 곧 다시 시작한다(몹).
   - 이야기의 장면 a · b · d 와 검은 화면(`/kill` · 공허): 그것을 처음부터 다시.
   - 그 밖: 체크포인트.
13. 클리어(`on_clear`): 단계 7. 엔딩은 검은 화면으로 닫히고, 그것이 걷히는 동안 이미 그 자리에서 움직일 수 있다(다 걷히면 `flow/clear/show`). 엔딩의 음악은 끝까지 흐르고, 새 싸움 · 처음부터에서 멎는다. 소리도 글도 버튼도 없다. 다시 하기는 트리거다:
   `/trigger flRetry set 1` 은 다시 도전(경기장 입구로), `set 2` 는 처음부터(`rlk:reset`, 스폰 공터로). 치트 없이도 칠 수 있다.
   플레이어는 경기장에 그대로 있고 틈은 열려 있다. 아이템 · 버프는 주지 않는다.
   - 틈 밖 입구까지 걸어 나가면 단계 5 로 돌아가(`flow/arena/after`) 다시 걸어 들어가면 홍련전이 다시 시작된다.
   - 월드를 다시 열어도 트리거는 그대로 쓸 수 있다(`flow/on_join`).
14. 이야기가 없던 판에서 하던 월드(`flow/op/old`): 이야기는 끝난 것으로 치고(이야기 9, 문은 걷혀 있다) 하던 데서 이어진다. 설정도 다시 묻지 않는다. 일심정토는 노는 동안 뒤에서 한 번 지어 둔다(`flow/arena/plane`).
    오프닝부터 보려면 `rlk:reset`(11.9).

### 11.2 공터 (지금 맵의 값; 흐름은 생성된 저장소 `rlk:field map` 에서 읽는다)

| 공터 | 중심 (x, z) · 반지름 | 입구 = 체크포인트 | 자리 표시 몹 | 익히는 것 · 글을 넣을 키(`flow/text`) · 수업의 번호(`flow/ls/table`) | 닫는 관문 |
|---|---|---|---|---|---|
| Z0 스폰 | (902, 606) · 15.5 | 스폰 901.5 201 602.5 | 허수아비 1(AI 없음, 체력 200, 1초마다 채움) | 이동 · 시점(F5) · 좌클릭 공격 · `z0` · 1(Z1 까지의 길에서) | — |
| Z1 | (882.4, 514.3) · 18.5 | 885.1 201 530.9 | 추격 좀비 5(체력 60) | 콤보(연타 · 4타) · `z1` · 2 3 | 1 |
| Z2 | (840.5, 403.6) · 17.5 | 840.6 201 419.6 | 수련 검객 3(철 검, 체력 240): 패링 됨 | 패링(「다른 손과 아이템 맞바꾸기」 키): 흰 · 금빛 반짝임 = 맞기 7틱 전(쉬움에서는 종소리도) · `z2` · 4 5 | 1 · 2 |
| Z3 | (914, 304) · 17.5 | 909.3 201 319.2 | 수련 검객 3(도끼, 체력 240): 패링 불가 | 퍼펙트 닷지(「선택한 아이템 떨어뜨리기」 키): 노란 섬광 = 막을 수 없음 · `z3` · 6 7 | 2 · 3 |
| Z4 | (859, 191.9) · 22.5 | 864.9 201 212.0 | 우두머리 1(`rlk_fl_el`: 균형치 4칸 · 그로기 60틱, 체력 900) + 추격 좀비 2 | 균형치 · 그로기 · `z4` · 8 9 | 3 · 4 |
| 문 | (890.5, 102.5) | 문 앞 890.5 201 114.01 | 없음(장면 d, SPACE, 장면 g) | 없음 | 소용돌이 · 틈 |
| 일심정토 | (280.5, 440.5) · 걷는 반지름 25 | 시작 자리 280.5 201 463.5(체크포인트는 문 앞) | 라이덴 | 없음(팁 금지) | — |
| 경기장 | 입구선 x 878 ~ 884, z 33 | 입구 880.5 201 42.5 | 홍련 | 없음(팁 금지) | 틈(문이 걷히면 열린다) |

관문 n 은 공터 n 의 출구 쪽에 있다(맵 `gates[]`: 1 오크 · 2 바위 · 3 가문비 · 4 대나무). 닫기는 그 칸에 생물이 서 있으면 아무것도 놓지 않고(맵 레인의 `close`) 다음 틱에 다시 한다.

### 11.3 자리 표시 몹 (`flow/zone/*`, `flow/tr/*`)

- 모두 바닐라 좀비다: 태그 `rlk_fl_placeholder` · `rlk_fl_z<n>`, 떨굼 · 증원 없음. 낮에 타지 않게 엔티티 태그 `minecraft:burn_in_daylight` 에서
  좀비를 뺐다(`data/minecraft/tags/entity_type/`). **허스크는 쓰지 말 것**: 리소스팩이 허스크 텍스처를 비워 두었다(홍련의 몸이 리그 밑의 투명한 허스크라서).
  허스크로 부르면 든 무기 · 머리 장식만 공중에 떠 보인다. 예전 판이 부른 허스크는 `flow/zone/old_mob` 이 지우고 새로 부른다. 다음 틱에 몹 공통층(`mob/setup`)이 팩의
  몹으로 만든다(체력 `mhp0` · 체력바 · 균형치 · 아바타를 노림). 몹 생성기가 생기면 `flow/zone/k/*`(종류마다 함수 하나)만 바꾼다.
- 추격 좀비(`flow/tr/ch`): 바닐라 AI 로 몸(아바타)을 쫓는다(약 2.3 블록/초). 몸이 2.6칸 안이고 땅에 서 있으면 멈춰 서서(AI 끔, 표식
  `rlk_fl_hold`; 바닐라 근접이 닿는 약 2칸 안에 들기 전) 아래 수련 검객과 같은 타격 시계로 벤다(예고 · 패링 신호 · 휘두르기 · 타격; 원피해 20 →
  방어 뒤 16, 패링 됨). 타격 뒤 쉼 30틱. **한 번에 하나씩**: 한 좀비가 베기 시작하면 26틱 동안 다른 좀비는 기다린다(`#flChT fl`; 차례는 벤 횟수 `flCt` 가 적은 순). 몸이 3칸 넘게 멀어지면(타격 중이 아닐 때) 다시 쫓는다. 바닐라 공격력은 0 이라 멈추기 전에 바닐라
  근접이 닿아도 피해는 없다. 그로기 동안의 AI 는 균형치(`bal/fam/noai_*`)가 맡는다.
- 수련 검객(AI 없음, 제자리): 몸이 3.5칸 안이면 20틱에 걸쳐 한 번 벤다.
  - 1 · 5 · 9틱 조용한 예고(갑옷 소리 · 칼 둘레 빛; 텔레그래프 12틱 이상)
  - 8틱 노란 섬광(패링 불가 검객, 맞기 12틱 전: 전투의 패링 불가 경고) · 13틱 흰 · 금빛 패링 신호(패링 되는 검객, 맞기 7틱 전: 홍련의 신호)
  - 17틱 휘두르기, 20틱 타격(몸이 4칸 안; 닷지 창이 열렸으면 7칸 안) → 쉼 30틱(우두머리 24틱)
  - 타격은 팩의 피해 길(`player/hit_in`: 근접, 등급 0 · 우두머리 1, 패링 불가 `#hcNP 1`)이라 패링 · 닷지 · 방어가 그대로 판정된다.
    원피해 30 · 40(패링 불가) · 20(우두머리: 오래 버티므로 약하게) → 방어 뒤 24 · 32 · 16. 퍼펙트 패링은 그 검객의 균형치를 한 칸 깎는다(4번이면 그로기).
  - 공터의 타격은 플레이어를 넘어뜨리지 않는다. 빠르게 일어나기의 수업(9번: 11.4)을 하는 동안만 우두머리의 타격이 넘어뜨린다(`flow/tr/land`).
  - 박자 멈춤(`#btHold cb`) · 그로기 동안은 쉰다.
- 세대(`#flGen fl`, 몹의 `flGn`): 사망 · 다시 시작 · 시험 때 세대를 올리고 지운다. 읽히지 않은 청크에 남았던 옛 세대 몹은 다시 읽힐 때 지운다.

### 11.4 글자를 넣는 곳 · 하늘

대사와 이름 · 사망 화면 · 설정의 글 말고는 지금 모두 비어 있고, 빈 글은 아무것도 띄우지 않는다(명령도 소리도 없다). 넣을 때 고치는 자리는 하나씩이고, 부르는 쪽은 고칠 것이 없다.

표의 「다시 열기」는 월드를 닫았다가 여는 것이다. `/reload` 도 같은 일을 하지만 팩의 함수가 3만 개를 넘어, 게임에 준 메모리가 4 GB 보다 적으면 오래 멈추거나 끝나지 않는다
(서버로 잰 값: 1.6 GB 는 끝나지 않았고 2 GB 는 32초 멈춘 뒤 이어졌다).

| 글 | 넣는 곳 | 넣은 뒤 |
|---|---|---|
| 이야기의 대사(들어 있다) | `tools/talk/story.py` 의 `LINES`: 번호 → (말하는 사람, 글, 떠 있는 틱). 장면 a 101 ~ 106 · b 111 ~ 131 · d 141 ~ 144 · e 151 ~ 153. 말 사이의 숨은 `PAUSE`, 한 줄에 들어가지 않는 글은 `PAGES`, 줄 아래의 자판 그림은 `KEYS`. 뜨는 때는 장면의 대본에 있다(`sc.line(틱, 번호)`: 11.12) | 생성기 15. 뒤의 줄과 겹치면 대본의 틱을 고치고 10 |
| 대사 위의 이름(들어 있다) | 같은 파일의 `WHO`: `hr` 홍련 · `q` ??? · `sg` 라이덴 쇼군 · `me` 플레이어의 이름(놀 때 읽는다: `view/talk/name/get`). 줄마다 첫 칸에 이 이름을 적는다 | 생성기 15 |
| 길에서 배우는 조작법(비어 있다) | 줄은 `tools/talk/story.py`, 어느 수업에 뜨는지는 `flow/ls/table`. 넣는 차례는 이 절의 끝 | 생성기 15 · 다시 열기 |
| 문 앞의 키 그림(들어 있다) | SPACE 자판 그림 하나: `view/talk/key/space`. 그림은 `tools/build_dialogue.py` 의 `key_picture` | 생성기 15(그림은 리소스팩도) |
| 안내: 공터 · F5 · 키 설정 · 짓기 대기의 말 · 길이 열림 · 클리어(버튼은 `click_event` 를 단 채팅 줄) | `flow/text` 의 표(키마다 나오는 자리를 적어 두었다) | 다시 열기 |
| 홍련의 대사(원작의 글 그대로 들어 있다. 12번만 전투 중, 나머지는 컷신) | `tools/mboss_scarlet/api.py` 의 `LINES`(번호마다 장면을 적어 두었다). 화면에 떠 있는 때와 길이는 `LINE_AT`, 한 줄에 들어가지 않으면 `LINE_PAGES`(생성기 15 가 알려 준다). 위에 뜨는 이름은 `LINE_NAME`. 모양과 자리는 `tools/build_dialogue.py` 의 맨 위 | 생성기 4 · 5 · 15 |
| 즉사기 경고 | 같은 파일의 `WARN_TEXT` · `WARN_HL`(붉게 칠할 말) | 생성기 4 · 5 |
| 보스의 이름(체력바 위) · 처치 제목의 뒷말 | `tools/mboss_registry.json` 의 `name` · `winWord`(`sub` 는 어디에도 뜨지 않는다). 막대 위의 이름은 그림이라 리소스팩도 다시 만든다 | 생성기 1 · 5 · 7 · 11 |
| 사망 공간의 버튼(「돌아가기」가 들어 있다) | `player/death/ui_draw` 의 글 표시 `rlk_dth_b2`(포인터가 올라가면 판이 붉어지고 커진다: `hl_on` · `hl_off`). 글의 너비가 바뀌면 `player/death/ui_tick` 의 판정 자리도 판에 맞춘다 | 다시 열기 |
| 화면 포인터의 감도(글이 아니다) | `tools/build_fade.py` 의 `PTR_PER_DEG`(시선 1도에 가는 거리). 고치면 이 생성기가 `player/ptr/**` · `player/death/ui_tick` 에, `tools/build_skin_room.py` 가 `settings/room/zone` 에 적을 숫자를 알려 준다. 스킨이 도는 빠르기(`settings/room/enter` 의 `#wdK`)는 같은 비율로 곱하고, 누른 것과 끈 것을 가르는 거리(`settings/room/let` 의 `#wdMv`)는 나눈다 | 두 생성기 · 다시 열기 |
| 사망 공간의 제목(「사망했습니다!」가 들어 있다) | `player/death/ui_draw` 의 글 표시 `rlk_dth_ttl` | 다시 열기 |
| 무기의 이름 · 설명 | `char/weapon_item`(`v` 를 `player/hotbar/place` 와 같이 올린다) | 다시 열기 |
| 설정의 글(들어 있다) | `settings/open` · `settings/lv`. 스킨의 이름은 `tools/player_motion/cine/skin/skins.json`(그림의 글자: `tools/build_skin_room.py`) | 다시 열기 · 그 생성기 |

- 생성기의 번호는 6절의 표다. 한꺼번에는 `bash tools/dev/regen_all.sh`.
- `flow/text` 의 글은 {t 큰 제목, s 아랫줄, c 채팅} 가운데 있는 것만 뜬다. 키 이름은 keybind 컴포넌트로 쓴다: 플레이어가 바꾼 키가 그대로 보인다. 글은
  기다렸다가(저장소 `rlk:flow pk`) 플레이어의 큰 제목(`vBig`)이 비면 뜬다(사망 연출 위에 덮지 않음).
- 보스전(단계 6) 안에서는 흐름이 아무것도 띄우지 않는다(팁 금지).
- `nbt` 컴포넌트에는 `interpret:true` 를 붙인다: 26.3 은 없으면 글을 따옴표와 초록색(SNBT)으로 그린다. 아랫줄(s)은 약 190 px 안(한글 8 px)으로: 넘으면 큰
  GUI 배율에서 양끝이 잘린다.
- 하늘: 맵 레인의 하늘 고리(`field/sky/tick`)가 플레이어가 선 곳으로 오버월드 시계를 정한다(스폰 100500 · Z1 102000 · 경기장 114000 = 그믐
  자정 · 일심정토 690000; 192000 으로 나눈 나머지가 96000 ~ 119999 이면 그믐). 흐름은 `/time` 을 쓰지 않는다. 끄기: `scoreboard players set #fieldSky field 0`.
  경기장의 달은 하늘 카드(`field/cards`)라 진짜 달은 뜨지 않는다. 야간투시는 낮의 골짜기에서만 켜진다(`player/tick`): 경기장과 마지막 접근로는 밤이다.
  문의 소용돌이가 돌고 있는 동안 문 앞은 보랏빛 황혼이고, 걷히면 그 길이 경기장의 밤이 된다. 일심정토의 하늘과 물은 블록이 아니라 상자 하나에 그린 그림이다(`story/surf/ensure`: 플레이어가 그 안에 있는 동안만 선다).

**길의 수업에 줄을 넣는 차례.** 수업은 아홉이고 자리마다 하나나 둘씩 차례로 온다. 줄이 있는 수업만 뜬다: 하나만 채워도 되고, 빈 수업은 없는 것과 같다.

| 번호 | 수업 | 뜨는 자리 | 익힌 것으로 치는 때(`flow/ls/watch`) |
|---|---|---|---|
| 1 | 걷기 | 오프닝이 끝난 길(Z1 에 들어가기 전) | 모두 20틱을 걸음 |
| 2 | 평타 네 번 잇기 | Z1 | 4타가 나감 |
| 3 | 베타 스킬 | Z1, 2 다음 | 베타 스킬 1 ~ 4 를 씀 |
| 4 | 퍼펙트 패링 | Z2 | 퍼펙트 패링을 함 |
| 5 | 베타 스킬의 추가타 | Z2, 4 다음 | 추가타가 나감 |
| 6 | 퍼펙트 닷지 | Z3 | 퍼펙트 닷지를 함 |
| 7 | 버스트 스킬 | Z3, 6 다음 | 버스트 스킬 1 ~ 4 를 씀 |
| 8 | 그로기 | Z4 | 적이 그로기에 빠짐 |
| 9 | 빠르게 일어나기 | Z4, 8 다음. 넘어진 동안에만 뜬다 | 넘어진 뒤 스페이스로 일어남 |

1. `tools/talk/story.py` 의 `LINES` 끝에 줄을 더한다. 번호는 이 파일과 `tools/mboss_scarlet/api.py` 의 `LINES` 에 없는 것이면 된다(지금 쓰는 것: 1 ~ 23, 101 ~ 153 사이). 보기:

   ```python
       201: ('hr', '여기에 글', 90),
   ```

   칸은 차례로 말하는 사람(`WHO` 의 이름), 글, 떠 있는 틱(20틱 = 1초)이다. 글은 한 틱에 한 글자씩 나타나고, 틱은 빈칸을 뺀 글자 수보다 10 이상 커야 한다. 글 속의 `{p}` 는 플레이어의 이름이 되고(16글자로 센다), 큰따옴표와 `\` 는 쓰지 못한다.
   줄 아래에 SPACE 자판의 그림을 함께 세우려면 `KEYS` 에 `201: 'space'` 를 더한다. 너비를 넘는 글은 `PAGES` 에 `201: ('앞 쪽', '뒤 쪽')` 처럼 나누어 적는다(이어 붙이면 `LINES` 의 글과 같아야 한다).
2. `python3 tools/build_dialogue.py` 를 돌린다. 함수 `view/talk/l/201` 이 생긴다. 글이 너비를 넘거나, 틱이 모자라거나, 글꼴에 없는 글자가 있으면 그 줄의 번호를 말하고 멈춘다. 리소스팩은 바뀌지 않는다.
   (글꼴 `tools/talk/talk.ttf` 에는 완성형 한글 2350자와 영문 · 숫자 · 흔한 문장 부호가 있다. 없는 글자를 쓰려면 `tools/talk/make_font.py` 로 글꼴부터 다시 만들고 리소스팩을 낸다.)
3. `data/rlk/function/flow/ls/table.mcfunction` 에서 그 수업의 `{}` 를 `{l:201}` 로 바꾼다. 맨 앞의 `{}` 는 0 번째이고 쓰지 않으므로, 1번 수업은 둘째 칸이다. 보기(1번과 4번만 채움): `[{},{l:201},{},{},{l:202},{},{},{},{},{}]`. 한 수업에 줄은 하나다.
4. 월드를 닫았다가 연다. 보는 법: `/function rlk:flow/test/story {s:4}`(수업 1), `/function rlk:flow/test/zone {n:1}` ~ `{n:4}`(수업 2 ~ 9).
5. `python3 tools/dev/sim/story/test_way.py . lessons` 로 아홉 수업의 차례와 넘어가는 때를 본다. 첫 검사 「the table is empty …」는 표가 비어 있을 때만 돈다.

- 줄은 수업이 시작될 때 뜨고, 익히지 않으면 15초마다 다시 뜬다. 익히면 곧 흐려지고 같은 자리의 다음 수업으로 넘어간다. 자리를 벗어나면(공터를 깨거나 쓰러지면) 하던 수업은 버린다. 한 번 익힌 수업은 다시 오지 않는다(`#lsD fl`; `rlk:reset` 과 시험 명령은 처음으로 되돌린다).
- 놀 때의 줄은 화면 위쪽(보스의 체력바가 서는 자리 아래)에, 장면의 줄은 아래쪽에 뜬다.
- 수업 3 · 5 를 하는 동안에는 베타 에너지가, 7 을 하는 동안에는 버스트 에너지가 그 스킬을 쓸 만큼 채워진다. 9 를 하는 동안에만 Z4 우두머리의 타격이 넘어뜨린다.

### 11.5 점수 · 저장소 (목표 `fl`)

| 이름 | 뜻 |
|---|---|
| `#flSt` | 단계: 0 자리에 서기 전 · 1 ~ 4 다음 공터(Z1 ~ Z4) · 5 문 앞(이야기 6 · 8) · 경기장 입구 열림(이야기 9) · 6 보스전(`#flBs` 1 이면 라이덴, 0 이면 홍련) · 7 격파 |
| `#flSy` | 이야기의 걸음: 0 맵을 짓는 중 · 1 설정을 묻는 중 · 2 장면 a · 3 장면 b · 4 길 · 5 장면 d · 6 문 앞에서 SPACE 를 기다림, 라이덴전 · 8 싸움이 끝나고 문 앞 · 9 문이 걷힘(그 뒤는 이야기가 없던 때와 같다) |
| `#opSk` · `#opLv`(목표 `opt`) | 이 세계에서 스킨 · 난이도를 이미 물었다 1 |
| `#opP` · `#opK` | 이야기의 검은 화면(11.6): 0 없음 · 1 덮는 중 · 2 일심정토의 땅을 기다림 · 3 옮긴 뒤 40틱 · 4 싸움이 서기를 기다림 / 다음 일: 1 장면 a · 2 장면 b · 3 라이덴전 · 4 문 앞 · 5 장면 d |
| `#opE` | 장면 e 를 끝까지 보았다 1(다시 들어갈 때 그 마지막 부분부터) |
| `#opF` · `#flRp` | 일심정토의 땅을 붙들고 있다 1 / 이야기가 없던 판의 월드에서 일심정토를 아직 짓지 않았다 1 |
| `#gtN` | 문 앞의 SPACE 그림이 서 있다 1 |
| `#cp…` | 함께 걷는 홍련(`flow/cp/**`): `#cpG` 세대 · `#cpSt` 상태 · `#cpP` 생각의 차례(−1 = 곁에 바로 선다) |
| `#lsAny` · `#lsN` · `#lsD` · `#lsT` | 길의 수업: 표에 줄이 있다 · 지금 수업 · 익힌 마지막 수업 · 줄을 띄운 뒤의 틱 |
| `#flZs` | 지금 공터: 0 기다림 · 1 싸움 |
| `#flPl` · `#flHold` | 자리에 섬 · 맵 짓기 대기 |
| `#flG1` ~ `#flG5` | 관문 1 ~ 4 · 경기장 틈(5)을 닫아 둠 1 / 열어 둠 0. `flow/gate/set {n,v}` 로 바꾸면 `flow/gate/tick` 이 맞춘다(청크가 없으면 그 청크를 고정하고 기다림, 1초마다 다시 씀) |
| `#flPc` · `#flFa` | 짓기 대기의 진행 숫자(%) · 짓기가 실패로 끝난 뒤 센 틱(100 이면 처음부터 다시) |
| `rlk:flow cp` · `zc` · `ls` | 체크포인트(부활 자리 · 사망 뒤 갈 곳) · 지금 공터 · 수업의 표 |
| `rlk:talk who.me` | 플레이어의 이름(대사 위의 이름과 `{p}`) |

### 11.6 먼 이동 (`flow/go`)

- 흐름의 순간이동은 `flow/go` 다: 목적지 청크가 읽혀 있으면 바로, 아니면 그 청크를 잠깐 고정하고 읽힌 뒤 옮긴다. 안 읽힌 청크로 바로 옮기면
  아바타가 선택자에 보이지 않는 칸에 들어가, 시점 시스템이 아바타를 새로 만들고(`view/spawn`) 옛 마네킹이 쓰러지는 모습이 보였다
  (서버 기록 `Serialization errors … Invalid pose: dying`).
- 사망 연출 동안에는 돌아갈 자리(체크포인트)의 청크를 미리 고정한다. 그래서 `on_death` 의 이동은 바로 된다. 고정은 60틱 뒤에 푼다.
  경기장 단계에서 엔진의 경기장 작업이 그 상자를 쓰는 동안에는 기다렸다가 푼다.
- 이야기의 자리 이동(골짜기 ↔ 일심정토)은 `flow/op/black/on {k,in}` 이다: 화면을 `in` 틱에 걸쳐 검게 덮고, 갈 곳의 땅이 읽히기를 기다렸다가 `flow/go` 로 옮기고, 40틱 뒤 다음 일(`#opK`)로 넘긴다. 덮개는 40틱마다 다시 덮으므로 기다림이 길어도 걷히지 않는다.
  그사이의 `/reload` · 다시 접속 · 사망은 `flow/op/black/again` 이 그 일을 처음부터 다시 한다.
- 함께 걷는 홍련도 먼 이동을 따라온다: `flow/tp` 가 표시를 남기고(`#cpP fl -1`) 홍련은 플레이어의 곁에 바로 선다(`flow/cp/put`).

### 11.7 시험 명령

| 명령 | 하는 일 |
|---|---|
| `/function rlk:flow/test/story {s:4}` | 이야기의 그 걸음으로. 1 설정부터 · 2 장면 a · 3 장면 b · 4 길의 처음(오프닝이 끝난 자리) · 5 문 앞의 대화 · 6 문 앞의 SPACE · 7 라이덴전(장면 e 부터) · 8 라이덴전이 끝난 뒤의 문 앞 · 9 문이 걷힌 뒤(`flow/test/arena` 와 같다). 4 ~ 8 은 문의 소용돌이를 다시 세운다 |
| `/function rlk:flow/test/zone {n:2}` | 공터 n(1 ~ 4)의 입구로. 앞 공터는 깬 것으로 한다(관문 1 ~ 4 열고 틈은 닫음, 문의 소용돌이는 다시 선다). 곧 그 공터의 싸움이 시작된다. 홍련이 함께 있고 그 공터의 수업도 온다 |
| `/function rlk:flow/test/arena` | 공터와 라이덴전을 다 끝낸 것으로 하고(소용돌이가 걷힌다) 경기장 입구로. 틈으로 걸어 들어가면 홍련전 |
| `/function rlk:flow/test/boss` | 흐름의 길로 홍련전을 바로 시작한다(입구를 넘은 것과 같음) |
| `/function rlk:boss/test/special {id:"raiden"}` | 이야기 없이 라이덴의 1페이즈만(4절). 60 % 에서 저절로 끝난다 |
| `/function rlk:boss/test/pattern {id:1}` | 싸우는 중에 그 패턴을 바로. 번호는 4절, 목록은 `{id:"help"}` |
| `/function rlk:reset` | 맵을 처음부터(11.9). 언제든 된다 |
| `/function rlk:flow/test/rebuild` | 맵을 처음부터 다시 짓는다(약 30 ~ 45초). 그동안 대기 칸, 다 지어지면 스폰 공터. `rlk:field/build/start` 를 바로 불러도 같다(11.1 의 2) |
| `/kill @e[tag=rlk_fl_z2]` | 공터 2 의 몹을 모두 쓰러뜨린다. 곧 관문이 열린다 |
| `/function rlk:boss/test/kill` | 홍련 처치: 엔딩 → 클리어. 라이덴전의 끝은 `/function rlk:boss/test/pattern {id:60}` 으로 본다 |
| `/trigger flRetry set 1` · `2` | 클리어한 뒤 다시 하기: 1 경기장 입구로 · 2 처음부터. 시험이 아니라 놀이의 일부다(치트 없이 된다) |
| `/scoreboard players get #flSt fl` · `#flSy fl` | 지금 단계 · 이야기의 걸음(11.5) |
| `/function rlk:story/go {s:"b"}` · `/function rlk:story/stop` | 장면 하나만 돌리고 멈춘다(11.12). 이야기의 걸음은 맞춰 주지 않으므로 보통은 위의 `flow/test/story` 를 쓴다 |
| `/function rlk:settings/skin/set {n:2}` | 스킨을 바로 바꾼다(1 라피 · 2 2B · 3 이브) |
| `/function rlk:raiden/show {phase:1}` · `{phase:2}` · `{phase:3}` · `/function rlk:raiden/hide` | 라이덴의 모델만 세우고 치운다(11.11) |

`flow/test/**` 는 진행 중인 보스전과 장면을 먼저 접는다(보상 · 훅 없음). `story` · `zone` · `arena` · `boss` 는 맵이 지어지고 자리에 선 뒤에만 된다. 사망 화면에서는 거절한다(돌아가기 판을 먼저 누른다; `rlk:reset` 은 된다).

### 11.8 조작 (사용자 12-21 · 12-23 · 12-24)

놀기 전에 키를 바꾼다: 설정 → 조작 → 키 지정. 이름은 26.3 클라이언트의 한국어 화면 그대로다. 게임 안에는 건너뛰기 표시와 문 앞의 SPACE 그림 말고는 안내가 없다.

| 키 지정의 이름 | 바꿀 키 | 쓰임 |
|---|---|---|
| 달리기 | 왼쪽 Alt | 버스트 키: 누르고 있는 동안의 숫자가 버스트 스킬이다. 조작 화면의 달리기는 「홀드」로 둔다. 이 팩에 달리기는 없다 |
| 선택한 아이템 떨어뜨리기 | 왼쪽 Shift | 닷지. 무기는 떨어지지 않는다 |
| 웅크리기 | 안 쓰는 키 | 웅크리면 받침에서 내려 카메라가 흔들린다 |
| 단축 바 슬롯 1 | 마우스 오른쪽 버튼 | 스킬의 우클릭. 「아이템 사용/블록 놓기」도 오른쪽 버튼 그대로 둔다(버튼 하나에 둘을 지정한다) |
| 단축 바 슬롯 9 | 1 | 스킬 1 |
| 단축 바 슬롯 2 | 왼쪽 Alt | 버스트 스킬(Alt + 숫자)용. 달리기와 같은 키에 둘을 지정한다 |
| 단축 바 슬롯 8 | 2 | 스킬 2. 단축 바 슬롯 2 를 왼쪽 Alt 로 옮겼을 때만 |

나머지는 기본 그대로다: 공격/파괴 = 왼쪽 버튼, 다른 손과 아이템 맞바꾸기 = F(패링), 단축 바 슬롯 3 · 4 = 3 · 4, 점프 = 스페이스. 왼쪽 버튼에는 단축 바 슬롯을 지정하지 않는다.

| 동작 | 누르는 것 | 읽는 것 |
|---|---|---|
| 기본 공격 | 좌클릭 | 발전과제 `rlk:attack` → `combat/on_attack`. 빨리 누른 클릭은 기억했다가 친다. 4타 콤보, 타마다 0.6칸 나아간다. 치는 동안에는 걷지 않는다(`avatar.md` 1.1 · 2절) |
| 나가는 쪽 정하기 | 이동 키를 누른 채 좌클릭 · 스킬(좌클릭은 이동 키와 함께 눌러도 된다) | 그쪽으로 돌아 나간다(화면 기준 여덟 방향; 보기: 1타 뒤에 S 를 누른 채 좌클릭 = 뒤를 보며 2타). 타마다, 추가타마다 새로 정한다. 키를 누르지 않으면 조준선이 가리킨 가까운 적, 없으면 몸 앞이나 화면 앞의 가까운 적, 그것도 없으면 몸이 보던 쪽이다(`combat/face`) |
| 닷지 | 왼쪽 Shift | 통계 `minecraft.drop`(점수 `dgKey`)이 오른 틱(`player/def/input` → `player/def/key_ev` → `key_dodge` → `player/dash`). 손에 든 칸을 가리지 않는다. 한 번 누르면 한 번이고, 누르고 있어도 한 번이다. 버스트 키를 누르고 있는 동안에도 된다 |
| 패링 | F | `player/def/input` → `player/f_key` |
| 베타 스킬 1 ~ 4 | 우클릭 + 숫자 1 ~ 4 | `combat/rclick_do` · 고른 핫바 칸 → `player/sk/input`. 우클릭을 누른 채, 또는 누른 지 0.5초 안에 숫자. 둘을 같은 순간에 눌러도 되지만, 숫자를 우클릭보다 살짝(0.1초 안) 먼저 누르면 나가지 않을 수 있다 |
| 추가타(1 · 2 · 4) | 우클릭 + 같은 숫자를 한 번 더 | 스킬이 도는 중이나 끝난 뒤 잠깐 동안. 누르고 있는 것만으로는 나가지 않는다 |
| 듀얼 브레이커 | 우클릭 + 3 을 누른 채 0.5초 | 짧게 누르면 실드 브레이커 |
| 버스트 스킬 1 ~ 4 | 왼쪽 Alt + 숫자 1 ~ 4 | `player/sk/in/num_s` · `in/pre` → `in/try_b`. Alt 를 누르고 있는 동안의 숫자. 둘을 같은 순간에, 또는 숫자를 살짝(0.15초 안) 먼저 눌러도 나간다. Alt 만 누르면 아무 일도 없다 |
| 버스트 스킬 안내 | 왼쪽 Alt 를 누르고 있는 동안 | 오른쪽 아래 칸이 버스트 쪽으로 바뀐다(`player/hud/tick`) |
| 빠르게 일어나기 | 완전히 넘어진 뒤(맞은 지 16틱) 스페이스 | `player/kd/lie`. 넘어지는 동안에는 7틱부터 누른 것을 기억했다가 그 틱에 일어난다. 누르지 않으면 5초 뒤 천천히 일어난다 |
| 설정 | 채팅에 `/function rlk:settings` | 글을 눌러 스킨과 난이도를 고른다(11.10) |
| 사망 공간에서 돌아가기 | 마우스를 움직여 화면의 포인터를 「돌아가기」에 올리고 좌클릭 | 화면은 멈춰 있고 시선이 돈 만큼 포인터가 움직인다: `player/ptr/tick`(계산) → `player/death/ui_tick`(버튼 위인가) → `player/ptr/show`(표시에 적기). 누르면 `player/death/click`. 그리는 것은 리소스팩의 셰이더(`tools/build_fade.py`). 저절로 돌아가지는 않는다 |
| 문으로 들어가기 | 문 앞에서 문을 보고, SPACE 그림이 서 있을 때 스페이스 | `flow/door/wait` → `flow/door/enter`. 그림이 선 동안에는 뛰지 않는다. 누르고 온 키는 세지 않는다: 놓았다가 다시 누른다 |
| 컷신 건너뛰기 | 스페이스를 1초 누르고 있기 | 이야기의 장면 a · b · d · e(11.12), 홍련전의 등장 · 2페이즈 전환 · 엔딩. 장면의 마지막 부분으로 가서 거기서부터 이어진다. 패링 패턴이 끝날 때의 장면 둘은 건너뛰지 못한다. 앞 장면부터 누르고 있던 키는 세지 않는다: 놓았다가 다시 누른다. 마지막 부분의 1초 앞부터는 표시가 없다: `view/skip` |

- 우클릭에 단축 바 슬롯을 지정하는 까닭: **이미 고른 칸의 숫자를 다시 누른 것은 서버에 오지 않는다**(클라이언트가 보내지 않는다). 우클릭이 매번 다른 칸으로 옮겨 놓아야 같은 숫자를 다시 누른 것이
  보인다. 그래서 숫자보다 우클릭을 먼저(또는 같은 순간에) 누른다: 숫자를 살짝 먼저 누르면 곧바로 온 우클릭의 칸이 그것을 덮어 서버에 닿지 않는다. 지정하지 않으면 같은 스킬을 잇달아 쓰거나 추가타를 내지 못한다.
- 숫자 1 과 우클릭의 칸을 맞바꾼 까닭: 마인크래프트는 한 틱(0.05초)에 누른 단축 바 슬롯 가운데 **번호가 가장 큰 것만** 보낸다. 우클릭의 칸이 가장 낮으면 숫자와 같은 순간에 눌러도 숫자가 남는다.
  참고 맵처럼 「단축 바 슬롯 9」를 마우스 오른쪽 버튼으로 지정하고 숫자를 기본 그대로 두어도 된다(버스트용 왼쪽 Alt 는 「단축 바 슬롯 8」). 다만 우클릭과 숫자를 같은 순간에 누르면 숫자가 사라지므로
  우클릭을 조금 먼저 눌러야 한다. 버스트 스킬도 같다: 이 설정에서는 Alt 를 숫자보다 먼저 누르고, 반 초 안에 숫자를 누른다(Alt 를 오래 누르고 있으면 키 반복이 숫자를 가린다. 위 표의 설정에는 이 제한이 없다). 팩은 어느 쪽인지 눌린 모양으로 알아낸다(`tools/dev/plan/split/skills.md` 3절). 키 설정을 바꾼 뒤 처음 두 번은 다른 스킬이 나가거나 나가지 않을 수 있다.
- 버스트 스킬에도 단축 바 슬롯을 지정하는 까닭은 우클릭과 같다: Alt 가 다른 칸으로 옮겨 놓아야 앞에서 쓴 숫자를 다시 누른 것이 보인다. 같은 버스트 스킬을 다시 쓸 때는 Alt 부터 다시 누른다.
  우클릭과 Alt 를 둘 다 누르고 있으면 나중에 누른 쪽의 스킬이 나간다. 에너지가 모자라면 스킬은 나가지 않고 BU 게이지가 깜빡인다.
- 닷지가 「선택한 아이템 떨어뜨리기」인 까닭: 서버가 알 수 있는 키는 몇 개뿐이고, 닷지(왼쪽 Shift)와 버스트(왼쪽 Alt)가 서로 다른 키가 되면서 「달리기」 하나로는 모자란다. 누를 때마다 손의 무기가 하나
  떨어진 것으로 세어지고, 같은 틱에 그 칸으로 돌려놓고 바닥의 것은 지운다: 보이지도 들리지도 않는다. Ctrl 을 누른 채여도 같다. 개발자 모드에서는 들고 있던 블록이 정말로 떨어진다(닷지는 무기를 들었을 때만).
- 누르고 있는 키는 운영체제가 되풀이해 보낸다. `player/def/key_ev` 가 그것을 거르고, 첫 되풀이까지의 시간(Windows 의 네 설정 0.25 · 0.5 · 0.75 · 1초)도 스스로 알아낸다(처음 값 0.5초). 꼭 그 시간 뒤(앞뒤 0.05초)에
  다시 누른 것, 누르고 있던 키를 뗀 지 0.3초 안에 다시 누른 것, 컷신이 끝난 지 0.5초 안에 누른 것만 되풀이가 아닌지 보고 0.1초 늦게 나간다. 재사용 대기 중에 눌러 거절된 것의 둔탁한 소리도 0.1초 늦다.
- 달리기 · 단축 바 슬롯 2 · 선택한 아이템 떨어뜨리기는 셋을 함께 바꾼다. 12-24d 까지의 설정(앞의 둘이 왼쪽 Shift)을 그대로 두면 버스트 스킬은 왼쪽 Shift + 숫자, 닷지는 Q(떨어뜨리기의 기본 키)다. 하나만 바꾸면
  같은 버스트 스킬을 잇달아 쓸 때 빠지거나, Alt 만 눌렀는데 버스트 스킬이 나갈 수 있다.
- 조작 화면의 「종료 단축키」는 끄는 것이 좋다. 켜져 있으면(기본) Alt + F4 가 게임을 끈다: 왼쪽 Alt 를 누른 채 숫자 4 를 누르려다 그 위의 F4 를 누르는 실수다.
- Windows 에 입력 언어를 둘 이상 넣어 두었으면 왼쪽 Alt 와 왼쪽 Shift 를 함께 눌렀을 때 입력 언어가 바뀔 수 있다(Windows 의 「입력 언어 바로 가기 키」에서 끈다).
- 서버는 키 설정을 읽거나 바꾸지 못한다. 게임 안의 키 안내(`flow/keys`)도 지금은 글이 없으므로(11.4) 이 표를 보고 미리 바꾼다.
- 걷는 속도는 하나다(4.3 블록/초; `view/move`). 평타와 스킬이 도는 동안에는 걷지도 뛰지도 않고, 닷지와 패링은 평타를 언제든 끊는다. 방향키와 닷지 키를 한 틱에 같이 눌러도 지금 누른 방향으로 피한다(`key_dodge` 가 `view/move` 를 먼저 부른다).
- 걷는 방향을 바꾸면 보이는 몸이 자연스럽게 뒤따라 돌고, 속도는 네 틱 안에 새 방향으로 바뀐다. 닷지 · 평타 · 패링은 그것을 기다리지 않고 누른 틱에 시작한다(`avatar.md` 1.2).
- 핫바의 둘째 ~ 아홉째 칸과 왼손은 보이지 않는 채움 무기다(`player/hotbar/fill`; 크리에이티브에서도): 어느 칸이 골라져 있어도 공격 · 패링 · 스킬이 그대로 되고, F 와 Shift 를 한꺼번에 눌러도 둘 다 받는다. 공격은 손에 든 것을 아예 보지 않는다. 아바타가 드는 것은 늘 첫째 칸이다.
  핫바에 다른 아이템을 넣으면 지우지 않고 인벤토리의 빈칸으로 옮긴다(`player/hotbar/own`; 개발자 모드에서는 그대로 둔다). 칸의 번호는 아이템의 표식(`rlk_ui.sk` 1 ~ 4 · `rlk_ui.n` 8 · 9)으로 읽는다.

### 11.9 처음부터 다시: `/function rlk:reset` (사용자 12-22)

맵을 처음부터 다시 한다. 진행 · 공터 · 관문 · 문 · 플레이어의 체력과 상태를 처음으로 하고 스폰 공터에 세운 뒤, 바로 검은 화면을 지나 오프닝(장면 a)부터 시작한다. 이미 고른 스킨과 난이도는 다시 묻지 않는다. 인벤토리와 상태 효과는 비우고 칼을 다시 준다(크리에이티브도). 클리어한 뒤의
`/trigger flRetry set 2` 도 이 함수다.
채팅창에 그대로 친다. 명령어가 켜져 있어야 한다: 치트 없이 만든 월드에서는 ESC → 「세계 설정」 → 「명령어 허용」을 켜고 「변경 사항 적용」을 누른다. 서버 콘솔에서는 `function rlk:reset`.

| 부른 때 | 일어나는 일 |
|---|---|
| 공터 싸움 · 걷는 중 · 클리어한 뒤 | 바로 검은 화면, 그리고 오프닝 |
| 보스전 · 장면 | 싸움과 장면을 접고(보상 · 훅 없음) 카메라 · 음악 · 체력바를 걷은 뒤 위와 같다. 홍련의 경기장이 진홍 · 검정이면 달밤으로 되돌린다 |
| 사망 연출 · 사망 공간 | 돌아가기 판을 누른 것과 같다. 검은 화면 아래에서 스폰 공터로 가고(약 1초) 오프닝이 이어진다 |
| 스킨을 고르는 흰 방 | 들어오던 자리로 먼저 돌아온 뒤 위와 같다 |
| 맵을 짓는 중 | 그대로 대기 칸에서 기다린다. 다 지어지면 저절로 처음부터 시작한다 |
| 플레이어가 없을 때(서버 콘솔) | 다음에 들어온 플레이어가 처음부터 시작한다 |
| 개발자 모드 · 관전 · 서바이벌 | 모험 모드의 보통 플레이로(크리에이티브만 그대로) |

블록은 다시 짓지 않는다. 크리에이티브로 부순 블록까지 되돌리려면 `/function rlk:flow/test/rebuild`(약 30 ~ 45초).

### 11.10 설정: `/function rlk:settings` (사용자 12-24)

세계를 처음 시작하면 저절로 묻는다(11.1 의 4): 스폰 공터에서 1.5초 뒤 흰 방이 열리고, 나오면 난이도의 줄이 채팅에 뜬다. × 로 나온 것도 스킨을 고른 것으로 친다. 그 뒤에 바꿀 때는 아래의 명령이다.

채팅창에 그대로 친다(명령어가 켜져 있어야 한다: 11.9). 두 줄이 뜨고, 채팅창을 연 채로 글을 눌러 고른다. 고른 것은 월드에 남는다(`#skin` · `#lv`, 물었다는 표시 `#opSk` · `#opLv`, 목표 `opt`; `/reload` · `rlk:reset` 에도).

| 글 | 누르면 |
|---|---|
| 스킨 설정 | 화면이 하얘지고 스킨을 고르는 흰 방으로 간다. 싸움 · 컷신 · 검은 화면 · 넉다운 · 스킬 · 사망 · 맵을 짓는 중에는 글이 어둡고 눌리지 않는다(`settings/may`). 채팅창은 누른 뒤에도 열려 있다: Esc 로 닫는다 |
| 난이도 설정: 쉬움 · 보통 · 어려움 · 극한 | 그 자리에서 바뀐다(싸우는 중에도; `rlk:diff/set`). 지금의 난이도가 붉다 |

흰 방(`settings/room/**`)에서는 마우스가 포인터다(사망 공간과 같은 것: `player/ptr/**`).

| 하는 것 | 일어나는 일 |
|---|---|
| 양옆의 화살표나 옆의 스킨을 누름 | 옷걸이를 밀듯 그 스킨이 가운데로 온다(8틱) |
| 가운데 스킨을 누른 채 마우스를 움직임 | 그만큼 돈다. 시선 55도 = 한 바퀴, 위아래는 85도까지. 놓으면 조금 더 돌다 멈추고 그대로 있다 |
| 아래의 이름을 누름 | 그 스킨을 입고 들어오던 자리로 돌아간다. 입고 있는 스킨의 이름 옆에는 ✓ 가 있다 |
| 오른쪽 위의 × 를 누름 | 고르지 않고 돌아간다. 방 안에서 `rlk:settings` 를 다시 불러도 같다 |

- 방은 사망 공간의 그 상자(`player/death/room_build`)에 흰 안감을 댄 것이다. 벽 · 바닥 · 이름 · 화살표 · × 는 모두 그 안감 한 장에 셰이더가 그린다(`studio.glsl`; 지금의 모습은 `settings/room/say` 가 안감의 색 하나로 알린다). 스킨은
  부품을 하나로 묶은 아이템(`player_motion/<스킨>/figure`)의 디스플레이 셋이다.
- 채팅에 남아 있는 설정 두 줄과 그 어두운 띠는 방 안에서 그리지 않는다: 셰이더가 카메라가 이 방에 있는지 보고, 글은 그 두 줄만 쓰는 네 가지 색으로 알아본다(`core/gui.vsh` · `core/text.vsh`). 색을 바꾸면 `settings/open` · `settings/lv` 와 `build_player_hud.py` 를 함께 고친다.
  사망 화면은 같은 자리이므로, 흰 방에 갈 수 없을 때 띄우는 글은 눈으로는 같은 다른 네 색이다(`settings/lv`): 사망 화면에서도 난이도를 바꿀 수 있다. 방 안에서는 보이지 않는 글을 눌러도 듣지 않는다(`settings/click`).
- 단계는 사망 연출의 점수를 같이 쓴다: `dthP` 5 들어가는 중 · 6 방 · 7 나가는 중. 진행 · 체력 · 에너지 · 관문은 손대지 않는다. 방에 있는 동안은 모험 모드이고 나갈 때 되돌린다.
- 누르고 있기: 데이터팩은 클릭을 한 번씩만 본다. 눈을 감싼 방벽을 누르고 있는 동안 손의 아이템의 구성 요소를 틱마다 바꾸면 클라이언트가 누르기를 틱마다 새로 시작하고, 그때마다 마법 부여 `rlk:hold`(`minecraft:hit_block`)가
  `settings/room/hit` 를 부른다. 세 틱이 비면 놓은 것이다(`settings/room/hold`). 마법 부여는 월드를 열 때만 읽힌다: 데이터팩을 갈고 `/reload` 만 한 월드에서는 클릭만 된다(스킨은 한 번 누르면 잡고 또 누르면 놓는다). 월드를 다시 열면 된다.
- 조작 설정의 「공격/파괴」가 「전환」이면 한 번 누르면 잡고 또 누르면 놓는 것이 된다.
- 어떻게 끊겨도 `settings/room/finish` 한 곳을 지난다: `/reload` · 다시 접속 · `rlk:fix` · `rlk:reset` · `rlk:uninstall` · 밖으로 옮김 · 둘째 플레이어. `/kill` 만 바닐라의 사망으로 간다(`settings/room/vanilla`).
- 글을 누르면 바닐라가 답(「… 값을 설정함」)을 띄우므로 설정을 띄운 뒤 60초 동안 `send_command_feedback` 을 끈다(`settings/hush` · `quiet`). 맨 처음 친 `/function rlk:settings` 의 답 한 줄은 뜬다.

### 11.11 라이덴의 모델만 보기: `/function rlk:raiden/show {phase:2}` (사용자 12-25)

라이덴의 싸움은 1페이즈까지다. 2 · 3페이즈는 모델과 서 있는 자세만 있다(설계: `tools/dev/plan/raiden/design.md`). 세 페이즈의 모델을 싸움 없이 세워서 본다.

| 명령 | 하는 일 |
|---|---|
| `/function rlk:raiden/show {phase:1}` | 1페이즈(본체와 창)를 아바타의 7칸 앞, 다섯 칸 오른쪽에 이쪽을 보게 세운다 |
| `/function rlk:raiden/show {phase:2}` | 2페이즈(번개 갑주)를 아바타의 7칸 앞, 조금 왼쪽에 이쪽을 보게 세운다. 다시 부르면 새 자리로 옮긴다 |
| `/function rlk:raiden/show {phase:3}` | 3페이즈(일심)를 같은 식으로 조금 오른쪽에 세운다. 셋을 함께 세워도 겹치지 않는다 |
| `/function rlk:raiden/hide` | 모두 치운다. `rlk:reset` · `rlk:uninstall` 도 치운다. 멀리 떨어져 청크가 내려간 모델은 그 근처로 돌아가면 그때 치워진다(부른 뒤 30분까지) |

- 본체는 홍련처럼 마인크래프트 스킨을 입힌 몸에 관절을 넣은 것이고(사용자 12-25), 그 위에 장식만 달았다. 스킨은 전 맵의 라이덴 스킨 그대로다(「전 맵 스킨 그대로」, `tools/raiden/skin.png`). 다른 스킨을 쓰려면 이 파일을 바꾸고 생성기를 다시 돌린다.
- 부품마다 아이템 디스플레이 하나다. 숨 쉬는 동작은 한 바퀴에 1페이즈 55틱, 2 · 3페이즈 120틱이고(2페이즈의 원판은 그 세 바퀴에 한 번 돈다), 밝기는 가장 밝은 값으로 고정했다(밤이나 그늘에서도 모델을 볼 수 있게).
- 판정과 체력이 없다. 때릴 수 없고 몸이 그대로 지나간다.
- 게임을 켜지 않고 돌려 보는 화면을 만드는 법은 `tools/raiden/README.md` 에 있다.

### 11.12 이야기의 장면: `story/`

대본은 사용자가 썼다. 대사는 한 글자도 고치지 않는다(글은 11.4, 장면표는 `tools/story/story.md`). 장면은 시계 하나(`#stT st`)로 처음부터 끝까지 도는 함수 묶음이고, 생성기 10 이 `tools/story/scene_*.py` 에서 만든다.

| 장면 | 곳 | 길이 | 건너뛰면 닿는 곳 | 시작하는 함수 | 내용 |
|---|---|---|---|---|---|
| a | 일심정토 | 832틱(41.6초) | 장면 b 의 1870틱 | `flow/op/black/done` | 플레이어가 눈을 뜬다. 라이덴 쇼군이 검기를 날리고, 균열에서 나온 홍련이 쳐내고 데리고 간다. 끝나면 검은 화면에서 스스로 b 로 이어진다 |
| b | 길의 처음(스폰 공터) | 1930틱(96.5초) | 1870틱 | a 의 끝(끊겼으면 `flow/op/black/done`) | 둘이 떨어진다. 대화, 좀비 넷, 손목이 봉인된 홍련. 끝나면 길을 걷는다 |
| d | 문 앞 | 290틱(14.5초) | 200틱 | `flow/door/talk` | 문 앞의 대화. 끝나면 SPACE 를 기다린다 |
| g | 문 앞 | 50틱(2.5초) | 건너뛸 수 없다 | `flow/door/enter` | 둘이 소용돌이로 걸어 들어간다. 라이덴전에 처음 들어갈 때만 |
| e | 일심정토 | 260틱(13초) | 140틱 | `flow/door/e` | 라이덴 쇼군의 말. 홍련이 꽃잎이 되어 사라지고 싸움이 시작된다. 끝까지 본 뒤 다시 들어갈 때는 140틱부터 |

- 하나만 돌리기: `/function rlk:story/go {s:"b"}`. 그 앞에 `/scoreboard players set #stLand st 1` 을 부르면 건너뛰면 닿는 자리에서 시작한다. `/function rlk:story/stop` 은 어디서든 바로 멈추고, 장면이 세운 것(배우 · 효과 · 덮개 · 카메라 · 대사 · 소리)을 모두 거둔다.
  플레이어는 장면의 자리로 옮겨지고, 그 자리의 땅이 아직 읽히지 않았으면 검은 화면에서 기다린다(`story/<장면>/far`). 이야기의 걸음(`#flSy fl`)과 함께 걷는 홍련은 맞춰 주지 않고, 장면 e 는 라이덴전이 서 있을 때만 돈다: 그래서 시험에는 `flow/test/story` 를 쓴다(11.7).
- 끝: 엔진이 `flow/op/done_<장면>`(b · d · g · e)을 부른다. 장면 b · d · e 의 끝은 암전 없이 카메라가 플레이 시점으로 이어지고 바로 움직인다. b 와 d 는 홍련을 선 채로 남기고 흐름이 이어받는다(`flow/cp/take`).
- 건너뛰기: 11.8. 첫 틱부터 닿는 곳의 20틱 앞까지 된다(a 는 812틱까지). 앞의 장면부터 누르고 있던 키는 세지 않는다.
- 도는 동안: 플레이어는 연출 카메라에 붙잡혀 있어(관전 모드: `mboss/cam/hold`) 움직이거나 치지 못하고, 화면의 칸은 모두 쉰다(`hudHold`). 흐름도 멈춰 있다(`flow/tick` 이 `#stOn st` 를 본다). 장면 e 에서는 라이덴의 몸이 이미 싸움의 그 몸이고, 싸움의 시계가 장면이 끝날 때까지 서 있다.
- 끊기면: 사망 · 나갔다 옴이면 장면이 세운 것을 거두고(`story/away`) 돌아왔을 때 그 장면을 처음부터 돌린다. a · b · d 는 검은 화면을 지나고(`flow/op/resume`), g 였으면 문 앞의 SPACE 부터다. `/reload` 도 그 장면의 처음부터다. 개발자 모드에서는 카메라 없이 시계만 흐른다.
- 장면 a · b 앞에서 플레이어의 이름을 읽는다(`view/talk/name/get`): 대사 114 · 115 의 `{p}` 와 플레이어의 줄 위에 뜨는 이름이다.

**장면을 고치는 차례.** 쓰는 말은 `tools/story/engine.py` 의 머리말에 모두 있다. 자리 · 길이 · 태그의 약속은 `tools/story/api.py` 에 있다.

1. `tools/story/scene_a.py` · `scene_b1.py`(0 ~ 899틱) · `scene_b2.py`(900틱부터) · `scene_d.py` · `scene_g.py` · `scene_e.py` 의 `build(sc)` 를 고친다. 한 줄이 한 가지다:

   ```python
   sc.shot(444, 길, 'a name she seems to know')   # 444틱에 새 컷: 길 = [(틱, 눈, 보는 곳), …]
   sc.line(456, 115)                              # 대사 115 가 456틱에 뜬다
   sc.lens((444, 'near'))                         # 어디까지 또렷한가
   sc.fx(486, 'bolt_sky', (280.5, 201, 440.5))    # 효과 story/fx/<이름>
   sc.hr.play(900, 'op_b2')                       # 홍련의 클립(sc.av 플레이어 · sc.rd 라이덴)
   ```
2. 클립(동작)을 고쳤으면 그 리그부터: 홍련 `tools/scarlet_op_*.mjs` → `tools/build_scarlet_rig.mjs`, 플레이어 `tools/player_motion/cine/op_*.mjs` → `tools/build_player_rig.mjs`, 라이덴 `tools/raiden/clips/op_*.mjs` → `tools/build_raiden_rig.mjs`. 이어서 `node tools/story/poses.mjs hr op_b2`(그 배우와 클립의 관절 자리).
   길이가 달라지면 `tools/story/clips/*.json` 의 숫자도 고친다.
3. `python3 tools/build_story.py --only b`, 월드를 닫았다가 열고 `/function rlk:flow/test/story {s:3}`.
4. 시험은 `tools/dev/sim/story/` 다(7절).

## 12. 묶기 · 설치 · 판 기록

### 12.1 묶기

`tools/` 는 넣지 않는다. `zip` 은 있는 파일에 덧붙이므로 먼저 지운다.

```bash
OUT=<내보낼 폴더의 절대 경로>; mkdir -p $OUT
cd <저장소>/scarlet && rm -f $OUT/scarlet.zip && zip -qr $OUT/scarlet.zip pack.mcmeta README.md data && unzip -tq $OUT/scarlet.zip
```

판마다 `load.mcfunction` 의 도장(저장소 `rlk:config build` = 「MM-DD …」)과 `pack.mcmeta` 설명 끝의 날짜를 같이 고치고, 7절 게이트를 돌린 뒤
아래 판 기록에 한 줄을 더한다. 도장은 화면에 뜨지 않는다. 월드에 든 판은 `/data get storage rlk:config build` 로 본다.

### 12.2 새 월드에 넣는 법

이 팩은 오버월드를 평지로 바꾸므로(`data/minecraft/dimension/overworld.json`) **월드를 만들 때** 넣어야 한다. 이미 있는 월드에 넣지 않는다: 접속하자마자
**인벤토리와 입은 장비가 지워지고**(`player/reset_one` 의 `clear`), 세계 규칙 · 게임 모드가 바뀌고, 골짜기가 옛 지형 위 공중에 지어진다.

1. 리소스팩을 먼저 켠다: `rlk_hud_resourcepack_1226.zip` 을 설정 → 리소스 팩 창에 넣어 「선택됨」 쪽으로 옮기고, 예전 `rlk_hud_resourcepack_….zip` 은 빼 둔다. 이 판은 새 리소스팩이
   꼭 있어야 한다: 게이지와 스킬 안내를 화면 구석으로 보내는 셰이더와, 라이덴 · 일심정토의 물과 하늘 · 장면의 효과가 리소스팩에 있다.
2. 새 월드 만들기 → 「데이터 팩」 → `scarlet.zip` 을 창에 끌어다 놓고 선택됨 쪽으로 옮긴다. `roguelike` 데이터팩은 함께 넣지 않는다. 월드 종류는
   무엇이든 된다(팩의 차원 정의가 쓰인다). 처음부터 다시 하기(11.9)와 시험 명령(11.7)을 쓰려면 치트를 켜고 만든다.
   치트 없이 만든 월드에서는 ESC → 「세계 설정」 → 「명령어 허용」을 켜고 「변경 사항 적용」을 누른다(26.3 클라이언트에서 확인).
3. 월드를 만든다. 「실험적 설정」 경고가 나오면 계속한다(이 팩의 하늘 타임라인 `timeline/arena_sky.json` 때문에 뜨는 바닐라 안내; 그 월드를 다시 열 때도 뜰 수 있다).
4. 첫 접속 때 맵을 짓는다(약 45초, 대기 칸). 화면에는 진행 숫자(「37%」)만 나온다. 그동안 11.8 의 표대로 키를 바꾸고(설정 화면을 연 동안은 게임과 짓기가 멈췄다가 이어진다) F5 로 3인칭을 켠다.
5. 다 지어지면 스킨을 고르는 흰 방이 저절로 열리고, 나오면 채팅에 난이도의 줄이 뜬다. 채팅창을 열어(T) 글을 누르고 Esc 로 닫으면 오프닝이 시작된다(11.1 의 4).

판을 올릴 때는 새 월드가 필요 없다: 월드 폴더 `datapacks/` 의 zip 을 새것으로 바꾸고(판 기록에 새 리소스팩이 적혀 있으면 그것도) 다시 연다(지어진 맵은 그대로 쓴다. 맵이 바뀐 판이면 `/function rlk:flow/test/rebuild`). 다시 열지 않고 `/reload` 만 하면 흰 방에서 스킨을 잡고 돌리는 것이 클릭으로만 되고(11.10), 게임에 준 메모리가 적으면 멈춘다(11.4).

### 12.3 판 기록 (최신이 위)

- **12-26** 이야기가 들어갔다. 처음 시작하면 스킨과 난이도를 고르고, 오프닝을 지나 홍련과 함께 길을 걷고, 보랏빛 소용돌이의 문으로 들어가 새 보스 라이덴의 1페이즈와 싸운다. 60 % 까지 깎으면 문이 걷히고 홍련의 경기장으로 가는 길이 열린다. **새 리소스팩 12-26**: 데이터팩과 함께 바꾼다. 키 설정은 그대로 쓴다.
  하던 월드는 이야기가 끝난 것으로 치고 하던 데서 이어진다. 처음부터 보려면 `/function rlk:reset`.
  - 장면(사용자 12-25 의 대본. 대사는 글자 그대로다; 「내가 써놓지 않은 구도나 대사 간의 간격은 네가 판단해서 적절히 조절해」): 일심정토에서 눈을 뜨는 장면 41.6초, 길의 처음 96.5초, 문 앞의 대화 14.5초, 소용돌이로 들어가는 2.5초, 라이덴전의 입장 13초. 스페이스를 1초 누르고 있으면 마지막 부분으로 간다.
    끝나면 암전 없이 바로 조작으로 이어진다(11.12절).
  - 일심정토(「일심정토는 전 맵의 라이덴 보스 전장 비슷하게 갖고 오면 돼. 신사 건축물은 빼고」): 하늘과 물을 비추는 끝없는 수면이고, 장면 a · e 와 라이덴전이 여기서 벌어진다. 도리이와 건물은 없다.
  - 문(「맵도 새로 디자인해야 할 건데, 일심정토에서 나온 뒤 일심정토로 통하는 문의 보라색 소용돌이가 없어지고 그 뒤에 홍련 보스전으로 가는 길이 생기면 될듯」): 공터 Z4 와 홍련의 경기장 사이에 붉은 도리이가 서고, 어두운 보라색 소용돌이가 그 안에서 돈다. 문 앞은 문이 비치는 얕은 물이고, 돌을 딛고 건넌다. 바위 능선이 골짜기를 막아 그 뒤는 보이지도, 갈 수도 없다.
    싸움이 끝나면 소용돌이가 감겨 사라지고, 등불이 하나씩 켜지는 밤길이 도리이 너머로 드러난다. 하던 월드의 땅도 문 가까이에 가면 저절로 이렇게 바뀐다(맵을 다시 짓지 않아도 된다).
  - 라이덴의 1페이즈(「1페는 본체만 있으니까 홍련처럼 칼이나 창 휘두르는 패턴 위주면 좋겠어」, 「1페이즈까지 만든 버전을 우선 올려주면 돼」): 창으로 치는 패턴 여덟이고, 타격은 14틱의 박자에 놓인다. 체력 60 % 에서 무릎을 꿇으면 끝난다. 2 · 3페이즈의 싸움은 아직 없다.
  - 함께 걷는 홍련: 오프닝 뒤 문까지 곁에서 걷고, 싸우지는 않는다. 조작법을 가르치는 자리 아홉이 길과 공터에 들어 있고, 줄은 아직 비어 있다(「조작법 대사 직접 줄게」). 넣는 차례는 11.4절.
  - 스킨: 이브에게 긴 포니테일이 생겼다(「인게임의 이브는 긴 포니테일 머리를 하고 있는데, 이걸 구현할 수 있을까?」). 걷고 싸우는 동작마다 따라 흔들린다. 검 모양 비녀는 세 스킨 모두의 뒷머리에 꽂혀 있다.
- **12-25d** 보스의 체력바 위에 보스의 이름이 뜬다(사용자 12-25: 「보스 체력바 위에 보스 이름 있어야할듯」). 원본 게임처럼 막대 가운데 위에 있고 양옆에 작은 네모 넷씩이 붙는다. 두 팩을 모두 바꾼다.
- **12-25c** 보스의 체력바가 플레이어의 체력바와 같은 모양이 되고, 숫자가 없어졌다(사용자 12-25: 「보스 체력바랑 플레이어 체력바 디자인 좀 맞춰봐. 숫자 표기는 없어도됨」). 작은 흰 네모 세 줄이고, 잃은 만큼은 잠깐 붉게 남았다가 사라진다. 그 아래의 궁극기 게이지(보랏빛 다섯 묶음)와 균형치(노란 마름모)도 같은 모양으로 맞췄다. **새 리소스팩 12-25c**: 데이터팩과 함께 바꾼다. 월드와 키 설정은 그대로 쓴다.
- **12-25b** 라이덴의 팔꿈치와 무릎을 굽힌 자리의 바깥쪽에 벌어지던 틈을 메우고, 두 팔을 몸에서 조금 떼고, 3페이즈의 발을 바닥에 맞췄다. 데이터팩만 바뀌었다(리소스팩은 12-25 그대로).
- **12-25** 엔딩 컷신이 끝나면 화면이 분명히 어두워졌다가 돌아온다. 새 보스 라이덴의 2 · 3페이즈 모델이 들어갔다(싸움은 아직 없고, 명령으로 모델만 세워서 본다). **새 리소스팩 12-25**: 데이터팩과 함께 바꾼다. 월드와 키 설정은 그대로 쓴다.
  - 엔딩 뒤의 암전(사용자 12-25: 「엔딩 컷신 끝나고 암전 있어야해」): 암전은 있었지만 완전히 검은 때가 1초도 안 되어 눈에 잘 띄지 않았다. 이제 마지막 대사 뒤에 화면이 완전히 검어져 2.5초 동안 머물고, 그동안 카메라가 돌아온 뒤 천천히 밝아진다. 엔딩을 건너뛰어도 같다.
  - 라이덴의 모델(「라이덴 본체가 1페이즈, 번개 갑주를 착용한 상태가 2페이즈, 거기에서 좀 더 강화된 3페이즈도 만들면 좋겠어. 2페와 3페의 모델링을 해보자」): 2페이즈는 전 맵의 번개 갑주를 바탕으로 새로 만들었고, 3페이즈는 「일심 · 다섯 손, 한 자루」다(「3페 계속 만들어」). 본체는 홍련처럼 스킨을 입힌 몸에 관절을 넣고 장식만 달았다(「그냥 홍련처럼 마인크래프트 스킨에 관절만 만들어서 넣은 다음 장식만 다는게 좋을듯」). 스킨은 전 맵의 것 그대로다(「전 맵 스킨 그대로」). `/function rlk:raiden/show {phase:2}` · `{phase:3}` 으로 세우고 `/function rlk:raiden/hide` 로 치운다(11.11절). 설계와 앞으로의 구상은 `tools/dev/plan/raiden/design.md`.
- **12-24h** 등장 컷신의 카메라를 새로 짜고, 대사 사이의 간격을 원본 영상에 맞췄다. 컷신을 건너뛰면 마지막 부분으로 가서 거기서부터 이어진다. 화면의 마우스 포인터가 빨라졌다. **새 리소스팩 12-24h**: 데이터팩과 함께 바꾼다. 월드와 키 설정은 그대로 쓴다.
  - 등장 컷신의 카메라(사용자 12-25: 「초반 컷신에서 카메라가 시네마틱 움직임 없이 좀 경박하게 움직인다 해야하나? 좀 컷신답지 않아」): 샷을 모두 다시 짰다(17 → 16개: 술병을 드는 샷과 잔을 돌리는 샷이 하나가 되었다). 샷마다 카메라가 한 길을 고르게 움직이고, 샷 안에서 멈칫하거나 갑자기 빨라지지 않는다. 샷의 길이도 원본에 맞춰 늘려 급한 컷이 없다.
    느린 회전이 1.4도씩 끊기던 것도 없앴다(전에는 서버가 카메라의 방향을 그 눈금으로 줄여 보냈다). 홍련이 말하는 동안은 늘 얼굴 가까이다. 길이는 72 → 96.5초(원본 101.5초)다.
  - 대사 사이(「대사 간의 간격이 너무 짧은 구간이 몇 개 있어. 원본 영상을 보고 간격을 조절해줘」): 원본 영상의 자막이 뜨고 지는 때를 재서 맞췄다. 크게 달라진 곳은 등장의 7번째와 8번째 사이 0.2 → 2.75초, 8번째와 9번째 사이 0.7 → 3.05초, 4번째와 5번째 사이 3.3 → 5.9초,
    2페이즈 전환의 첫 두 대사 사이 3.5 → 5.25초, 엔딩의 「낭자, 여기까지 하세.」 뒤 0.4 → 0.8초와 「달빛과 바람을 안주 삼아... 말일세.」 뒤 2.2 → 3.2초다. 2페이즈 전환은 1.75초, 엔딩은 2.3초 길어졌다.
  - 건너뛰기(「스킵할 때 원래는 컷신의 마지막 부분으로 이동해서 진행되는데 지금은 컷신이 통째로 스킵돼. 이거 수정해주고, 패링 패턴 끝날 때의 컷신은 스킵이 안 돼야해」): 등장은 착지한 뒤 「낭자 생각은 어떤가?」부터, 2페이즈 전환은 「천지만물을 벤다는 건...」 바로 앞부터, 엔딩은 갓 인사와 마지막 대사부터 이어진다.
    자영 연참과 필살 · 자영 연참을 다 패링한 뒤의 장면 둘은 건너뛸 수 없고, SPACE 표시도 뜨지 않는다.
  - 포인터의 감도(「마우스 포인터 감도좀 올려주고」): 사망 화면과 스킨을 고르는 흰 방의 포인터가 같은 움직임에 1.8배 멀리 간다. 흰 방에서 스킨을 잡고 돌리는 것도 같은 만큼 빨라졌다.
- **12-24g** 스킨 셋(라피 · 2B · 이브)과 난이도 넷(쉬움 · 보통 · 어려움 · 극한)을 `/function rlk:settings` 에서 고른다. 넉다운된 홍련은 날아가 넘어지고, 퍼펙트 닷지는 누르고 있는 쪽으로 간다. **새 리소스팩 12-24g**: 데이터팩과 함께 바꾸고 월드를 한 번 다시 연다(`/reload` 만으로는 흰 방에서 스킨을 잡고 돌리는 것이 클릭으로만 된다). 월드와 키 설정은 그대로 쓴다.
  - 설정(사용자 12-24: 「설정은 지금은 function rlk:settings 로 할 수 있도록 하고, 설정에는 스킨 설정, 난이도 설정이 있게 해」): 채팅에 스킨 설정과 난이도 설정이 뜨고, 글을 눌러 고른다(11.10절).
  - 스킨: 라피 · 2B · 이브 셋이고, 루미네는 두 팩에서 뺐다. 스킨 설정은 흰 방으로 가서 옷걸이를 넘기듯 고른다. 양옆의 화살표로 넘기고, 가운데 스킨은 마우스로 잡고 돌려 모든 쪽에서 본다(「마우스로 스킨 잡고 돌리면서 모든 방향에서 스킨을 볼 수 있게 했으면 좋겠어」). 아래의 이름을 누르면 입는다.
    컷신의 배우도 고른 스킨으로 나온다. 싸우는 중과 장면 중에는 바꾸지 못한다.
  - 난이도 넷(「이렇게 바꾼 난이도를 '보통'으로 잡고, 아래의 난이도를 만들어」): 월드에 남고, 처음은 보통이다. 싸우는 중에 바꾸면 그 순간부터 쓴다. 표는 3.4절.
    - 보통(「받는 피해 +20%, 템페스트 회복량 +50%, 대미지 -30%」): 받는 피해 190 → 228 %(한 대로는 11 → 13, 15 → 18), 60 % 의 연참을 놓친 벌은 75 → 90 %(이것만으로는 죽지 않는다). 템페스트의 회복은 최대 체력의 10.5 → 15.75 %, 템페스트의 피해는 30 % 줄었다(모두 맞으면 526 → 370).
      「대미지 -30%」는 템페스트에만이다(사용자 12-25: 「템페스트 대미지만이야」). 다른 공격과 스킬의 피해는 그대로다.
    - 「홍련 공격 전 소리 없애기(패링 타이밍 잡게 도와주는 소리)」: 패링할 수 있는 타격 7틱 전의 종소리를 없앴다(쉬움에서만 난다). 금빛 별과, 막을 수 없는 공격의 예고 소리는 그대로다.
    - 「패링 및 닷지 판정 1틱 더 널널하게」: 퍼펙트 패링과 퍼펙트 닷지의 창이 3 → 4틱(0.2초). 이어지는 2단계 · 1단계 · 넓은 닷지의 끝도 1틱씩 뒤로 갔다. 어려움과 극한은 3틱이다.
    - 「넉다운 후 스페이스바로 빠르게 일어날 수 있게 되기까지의 시간 2틱 증가」: 맞은 지 14 → 16틱. 넘어지는 동안 누른 것은 전처럼 기억한다.
  - 엔딩의 마지막 암전(사용자 12-25: 「엔딩 맨 마지막의 암전도 없앤거야? 그건 안없애도 됨」): 12-24f 에서 뺐던 것을 되돌렸다. 모자 인사 위로 0.9초에 걸쳐 어두워지고, 그 아래에서 플레이어의 시점으로 돌아간 뒤 1.2초에 걸쳐 걷힌다. 대신 넣었던 꽃잎 장면은 뺐다. 다른 컷신 넷은 12-24f 처럼 끊기지 않고 이어진다.
  - 홍련의 넉다운(「제자리에서 넘어지는 게 아닌 아바타 반대 방향으로 날아가면서 넘어지도록」): 아바타 반대쪽으로 6칸을 간다. 0.5초를 날아 등으로 떨어지고, 낮게 한 번 튄 뒤 바닥을 쓸며 멈춘다. 쓸리는 길에 먼지와 꽃잎이 일고 억새가 눕는다. 벽이나 경기장의 가장자리에서는 그 앞까지만 간다.
    누워 있는 시간은 그대로 3초이고, 패링이나 쿼드러플렛으로 균형이 무너질 때는 전처럼 제자리에 주저앉는다.
  - 쿼드러플렛(베타 1의 추가타; 「제자리에서 쓰는 게 아닌 공중으로 점프(고도는 높지 않음) 후 살짝 전진하면서 찌르기로 변경」): 웅크렸다가 0.9칸 뛰어올라 나아가며 찌르고, 앞발이 닿은 뒤 조금 미끄러진다. 적이 코앞이면 웅크리며 0.4칸 물러났다가 찌르며 다시 나아간다. 타격 틱(13) · 판정 · 균형치 · 풀리는 틱은 그대로다.
  - 퍼펙트 닷지(「뒤로만 움직이는 것이 아닌 누르고 있는 방향대로 움직이도록 변경, 이동 거리 -40%」): 누르고 있는 이동 키의 쪽으로 2.7 → 1.62칸을 간다. 옆은 옆 공중돌기, 앞은 앞 공중돌기, 뒤와 키를 누르지 않았을 때는 전처럼 적의 반대쪽으로 뒤 공중돌기다. 느린 화면의 길이와 판정은 그대로다.
  - 퍼펙트 패링의 소리(「-30%」): 겹쳐 나는 소리 열여덟을 모두 0.7배로 줄였다.
  - 대미지 숫자(「삭제(적과 플레이어 모두)」): 적과 플레이어 위에 뜨던 숫자를 만드는 함수와 자료를 모두 뺐다. 체력바와 그 위의 숫자는 그대로다.
- **12-24f** 컷신이 끝나면 화면이 끊기지 않고 그대로 플레이로 이어지고, 컷신의 색으로 싸운다. 컷신 다섯은 모두 스페이스를 길게 눌러 건너뛴다. 퍼펙트 닷지에 느린 화면과 붉은 이펙트가 생겼다. **새 리소스팩 12-24f**: 데이터팩과 함께 바꾼다. 월드와 키 설정은 그대로 쓴다.
  - 컷신의 끝(사용자 12-24: 「컷신이 끝나고 플레이 화면으로 돌아올 때 페이드인-페이드아웃 전환 없이 시점이 자연스럽게 이어지면서 바로 플레이할 수 있었으면 좋겠어」): 등장 · 2페이즈 전환 · 반격 장면 · 엔딩의 마지막 카메라가 플레이어의 시점(아바타의 뒤)까지 오고, 그 화면 그대로 조작이 돌아온다.
    화면을 덮던 검은색은 없다. 반격 장면은 그 화면을 위해 0.4초 길어졌다. 엔딩은 마지막 자세 뒤에 홍련이 꽃잎으로 흩어지고, 카메라가 플레이어의 뒤로 돌아오면서 끝난다. 엔딩의 음악은 끊지 않는다: 새 싸움을 시작하면 멎는다.
  - 플레이의 색(「지금 컷신의 색감으로 플레이할 수 있었으면 좋겠어」): 1페이즈는 등장 컷신의 남빛 밤, 2페이즈는 반격 장면과 엔딩의 붉은 들판이다. 경기장에 들어가는 길에서 천천히 그 색이 되고, 걸어 나오면 천천히 걷힌다. 흐림은 넣지 않았다. 공격의 예고 색은 그 색 아래에서도 그대로 보인다. 2페이즈 전환 컷신의 앞부분도 같은 밤으로 맞췄다.
  - 건너뛰기(「컷신 재생 중 오른쪽 위에 건너뛰기 UI를 넣어줘. space를 길게 누르면 space라 써있는 막대 주위로 원이 시계방향으로 점점 생기며 다 차면 건너뛰기가 되도록」): 컷신마다 오른쪽 위에 SPACE 라고 적힌 막대가 있고, 스페이스를 누르고 있으면 둘레의 원이 시계 방향으로 1초 동안 찬다. 다 차면 그 장면의 끝으로 가서 바로 플레이로 이어진다.
    손을 떼면 원이 줄어든다. 전에는 등장과 2페이즈 전환만 건너뛸 수 있었고, 이제 반격 장면 · 엔딩 직전 · 엔딩도 된다.
  - 퍼펙트 닷지(「적 공격이 닿기 직전 닷지를 하면 약간의 슬로우 모션이 발생하고, 이브가 붉은색 이펙트에 휩싸이면서 공격을 피해야 해」): 닿기 직전에 피하면 약 0.6초 동안 세계가 느려진다(처음 0.4초는 4분의 1, 그 뒤 0.2초는 절반 빠르기). 그동안 배경은 어두운 잿빛이 되고, 아바타는 온몸이 진홍빛으로 물들어 붉은 안개와 결에 휩싸인 채 공중에서 몸을 넘긴다.
    누른 틱에 바로 움직이기 시작하는 것, 판정의 창, 버스트 에너지, 이어지는 타격에 맞지 않는 시간은 전과 같다. 설계는 3.3절에 있다.
  - 마우스 포인터(사용자 12-24: 「마우스 포인터 좀 밋밋해. 홍련 보스전의 분위기에 맞게 새롭게 디자인해줘」): 끝이 갈라진 은빛 칼날 조각이고, 날을 따라 홍련의 꽃잎 같은 붉은 빛이 붙어 있다. 버튼에 올리면 칼날이 밝아지며 꽃잎이
    옆으로 벌어지고(0.1초), 벗어나면 다시 붙는다. 움직이는 동안에는 끝 뒤로 가는 붉은 빛줄기가 남고 멈추면 사라진다. 누르는 자리는 칼끝이다. 키는 1080줄에서 약 73px(전에는 43px)이고, 손을 따라가는 빠르기는 전과 같다. 어두운 바탕에서도 흰 바탕에서도 보이게 가는 그늘을 둘렀다.
  - 베타 4스킬(「2차 발사에는 1차로 발사한 검기와 수직이 되는 검기 하나만 발사해야 해」): 1타는 ＼ 하나, 2타는 그것과 수직인 ／ 하나를 날린다. X 모양의 검기는 없앴다. 피해와 틱은 그대로다.
  - 소듐(「이건 왜뜨는거임? 소듐 빼야하나」): 모드 소듐을 켜도 억새가 바람에 흔들리고, 눈앞의 억새가 비키고, 밤의 연못이 어둡다. 켤 때마다 뜨던 붉은 비호환 알림도 나오지 않는다. 바닐라와 다른 점은 3.2절에 적었다.
- **12-24e2** (리소스팩만) 컷신의 배경 흐림을 3분의 1로 줄였다(사용자 12-24: 「블러 효과 너무 세」). 가장 큰 흐림의 반지름이 화면 높이의 1.8 → 0.6 %(`tools/post_fx/lens.glsl` 의 `RADIUS`, 수치는 내가 정한 것)라서
  달의 비석 · 절 · 등불을 알아볼 수 있다. 모든 컷에 같은 세기로 걸리는 것은 그대로다. **새 리소스팩 12-24e2**: 데이터팩은 12-24e 를 그대로 쓴다.
- **12-24e** 컷신의 고정 · 흐림 · 엔딩의 달리기를 고치고, 엔딩 바로 앞의 장면을 새로 만들었다. 버스트 키는 왼쪽 Alt 이고, 사망 화면에서는 가상의 마우스 포인터로 고른다. **새 리소스팩 12-24e**: 데이터팩과 함께 바꾼다. 월드는 그대로 쓴다.
  **키 설정 셋을 함께 바꾼다(11.8)**: 「달리기」 = 왼쪽 Alt, 「단축 바 슬롯 2」 = 왼쪽 Alt, 「선택한 아이템 떨어뜨리기」 = 왼쪽 Shift. 바꾸기 전에는 버스트 스킬이 왼쪽 Shift + 숫자, 닷지가 Q 로 남는다.
  - 컷신의 고정(사용자 12-24: 「컷신 상태에서 이동도 되는데 뭐냐이거 왜 고정풀렸음?」): 장면이 플레이어를 한 틱이라도 놓치면 그 장면이 끝날 때까지 다시 잡지 않는 규칙이 있었다. 그때부터 걸을 수 있고, 시점이 보통 3인칭으로
    돌아가고, 흐림 같은 화면 효과도 함께 꺼졌다. 이제 틱마다 확인해 놓친 다음 틱에 다시 잡고, 카메라 · 화면 효과 · 배우를 그 틱의 모습으로 되돌린다. 컷신이 아닌 짧은 준비 동작 셋(반격 뒤 2.8초, 마지막 연참 앞 5.8초와 3초)에서는 전처럼 움직일 수 있다.
  - 컷신의 흐림(「컷신의 블러 처리가 균일하지 않아. 어떨 땐 있는데 어떨 땐 없음」): 장면마다 따로 있던 배경 흐림을 하나의 렌즈로 바꿨다. 모든 컷신의 모든 화면에 같은 식과 같은 세기로 걸리고, 화면마다 초점이 맞는 거리만 다르다(3.2절). 색을 바꾸는 효과는 이제 배경도 인물도 흐리지 않는다. 등장 컷신에서 홍련의 얼굴만 또렷하고 허리 아래가 흐리던 화면도 없앴다.
  - 등장 컷신의 처음(「컷신 초반에 카메라 바로 앞에 대나무 지나가는 장면 수정해주고」): 카메라 바로 앞을 지나던 대나무 다섯 그루를 뺐다.
  - 엔딩의 달리기(「엔딩컷신 중에 루미네랑 홍련이 마주보고 달리는게 아니라 평행하게 달리는게 좀 어색함」): 두 사람이 한 줄 위에서 서로에게 달려든다. 전보다 빠르고(초속 5.6 → 8칸), 넓은 화면에서 둘 사이가 줄어들기만 한다. 렌즈 바로 앞의 검은 기둥도 뺐다.
  - 엔딩 바로 앞의 장면(「엔징 직전 6.5초 컷신을 겹치는 느낌이 안들게 새로 만들어줘」): 60% 의 반격 장면을 다시 쓰던 것을 버리고 7초짜리 새 장면으로 바꿨다. 막아 낸 것은 그림자였고, 그림자 여덟이 둘러서서 한꺼번에 달려든다. 부딪친 자리에 붉은 연꽃이 피고, 그 안에서 홍련이 튕겨 나온다.
    플레이어는 홍련의 칼집을 빼앗아 뒤에 서 있다. 홍련의 푸른 찌르기가 제 칼집에 꽂히고, 한 번의 베기에 홍련이 들판 끝으로 밀려난다. 플레이어가 칼집에 든 칼을 돌려주고, 홍련이 뽑으면 엔딩이다. 60% 의 반격 장면은 그대로다.
  - 버스트 키(「버스트 키를 Left Alt로 바꾸고 싶음」): 버스트 스킬은 왼쪽 Alt + 숫자다. 닷지는 왼쪽 Shift 그대로지만 「달리기」 대신 「선택한 아이템 떨어뜨리기」로 읽는다. 무기는 떨어지지 않는다. 오른쪽 아래 안내의 키 그림도 Alt 다.
  - 사망 화면(「사망 화면에서 시점을 움직여서 돌아가기 버튼을 선택하는게 아니라 마우스 포인터를 움직여서 선택하는 형식이면 좋겠음」, 「커맨드로 가상의 마우스 포인터를 화면에 띄워서 시선 움직이는걸 계산해서 화면에 띄우라는거임」): 화면은 멈춰 있고, 마우스를 움직이면 시선이 돈 만큼 가상의 포인터가 화면 위를 움직인다.
    「돌아가기」에 올리면 밝아지고, 좌클릭하면 돌아간다. 포인터는 화면 가장자리에서 멈춘다. 윈도우의 포인터는 쓰지 않는다. 창 크기 · 시야각 · F5 시점이 달라도 자리와 크기가 같다.
  - 피해량(「받는 대미지를 좀 키우고, 주는 대미지는 좀 낮춰. 그리고 템페스트 힐량 지금의 30%로 해.」): 받는 피해 150% → 190%(한 대로는 9 → 11, 12 → 15), 공격력 27 → 22(평타 한 대 27 → 22), 템페스트의 회복은 최대 체력의 35% → 10.5%.
  - 끝날 때 나던 발전 과제 소리를 없앴다(「끝날 때 발전과제 효과음 없애」).
- **12-24d** 홍련이 말할 때 입이 움직이지 않는다. **새 리소스팩 12-24d**: 데이터팩과 함께 바꾼다. 월드와 키 설정은 그대로 쓴다. 다른 것은 모두 12-24c 와 같다.
  사용자 12-24: 「홍련 입모양 너무 어색한데 그냥 가만히 놔도 될 것 같음」. 12-24b 에서 넣은 입 움직임(대사의 글자를 따라 벌리고 다물던 것)과 그 모델 · 그림 · 함수를 지웠다. 대사 · 자막 · 표정(보통 · 미소 · 눈 감음)은 그대로다.
- **12-24c** 홍련의 공격 하나하나의 모습을 영상에 맞췄다(12-24b 에서 다음 판으로 미룬 몫). **새 리소스팩 12-24c**: 데이터팩과 함께 바꾼다. 월드와 키 설정은 그대로 쓴다.
  패턴의 순서 · 타격의 틱 · 피해 · 판정 · 예고의 시점은 12-24 와 같다(자영 연참의 마지막 타격 앞에만 예고가 하나 늘었다). 공격마다의 모습은 3.2절에 있다.
  - 평타와 스킬의 조작이 바뀌었다(사용자 12-24, 11.8 · `avatar.md` 1.1 · 2절). 평타는 타마다 0.6칸 앞으로 나아가고(전에는 서서 칠 때만 나아갔고, 앞에 적이 없으면 0.3칸이었다), 치는 동안에는 걷지 않는다. 평타와 스킬은 누르고 있는 이동 키의
    쪽으로 나가고, 타마다 · 추가타마다 쪽을 바꿀 수 있다. 전에는 늘 조준선 쪽으로 나갔다. 보이는 몸은 두세 틱에 걸쳐 그쪽으로 돈다.
  - 공간 참(필살기): 첫 베기에 화면이 유리처럼 갈라지고, 둘째 베기에 조각이 되어 쏟아진다. 전장에는 비스듬히 꽂힌 빛줄 다섯이 둘째 베기까지 남고, 그 뒤에는 가는 빛의 실들이 화면에 걸려 있다가 옅어진다.
  - 황광 원참: 땅이 터지며 흰 분홍 원판과 기울어진 두 고리가 퍼진다. 황광 낙참: 떠 있는 칼자루에 별이 서고, 비단 같은 띠를 끌며 떨어져 방사 모양으로 터진다. 청광 돌파: 돌진하는 몸 뒤로 푸른 흰 빛줄기가 뻗는다.
  - 황광 섬월: 홍련이 빛의 공으로 흩어졌다가 조준이 잠기면 돌아와 가로지르고, 멈춘 자리에 원반이 열린다. 황광 난참: 엇갈린 선 셋이 한꺼번에 켜지고, 이어서 가는 빛들이 길게 늘어난다.
  - 회전 월륜: 바퀴마다 높이와 기울기가 다른 빛의 원판. 돌진 삼월참: 베기마다 큰 초승달 하나. 자광 십자참: 땅의 X 모양 폭발과 홍련을 감싸는 돔. 낙월 사선: 하늘에서 땅까지 내리치는 초승달 셋.
  - 흰 테의 베기는 칼빛이 더 넓고, 곧게 내려 베는 칼빛도 옆날이 아니라 초승달로 보인다. 쌍월참 · 오연 반월의 첫 베기는 테가 두 겹이고, 칼이 멎는 곳에 흰 불꽃이 인다.
  - 자영 포박 · 천공 낙월: 비단 같은 띠를 끌고 날아들어 잡고, 굵은 빛줄기와 불꽃 같은 폭발에 이어 번개가 감긴 하늘 기둥이 선다. 두 번의 자영 연참은 분신들의 뒤에 홍련이 거꾸로 떨어져 칼을 꽂고, 갓 아래로 웅크렸다가 치고 들어온다.
    게이지를 다 깎았으면 마지막 타격 앞에도 다른 베기와 같은 금빛 별과 종소리가 오고, 칼을 맞댄 그대로 반격 장면이 시작된다. 연참 사이에 저절로 떨어지던 번개 넷은 이 내리찍기의 하나로 줄었다.
  - 큰 빛의 그림이 끝에서 갑자기 꺼지지 않고 고르게 옅어진다.
  - 낙월 사선과 자영 포박에서 떠 있는 홍련은 더 낮고 앞쪽에 있어 온몸이 화면에 남고, 타격을 알리는 별은 보스 체력바를 피해 어깨 옆에 뜬다. 기본 공격을 맞히려면 걸어 들어가야 하는 것은 전과 같다.
  - 엔딩: 홍련이 플레이어 쪽으로 돌아서는 화면이 시작될 때 홍련이 한 틱 동안 앞 화면의 자리에 남아 보이지 않던 것을 고쳤다.
  - 쓰지 않는 파일을 지웠다: 없어진 보상 장면의 동작(홍련 셋 · 배우 하나), 아무도 부르지 않는 효과 프리셋 19개와 소리 7개, 그림 11개.
- **12-24b** 사용자가 보낸 영상에 맞춰 전장 · 2페이즈 전환 · 전투의 이펙트를 새로 했다. **새 리소스팩 12-24b**: 데이터팩과 함께 바꾼다. 월드는 그대로 쓴다(경기장만 저절로 새로 지어진다). 조작은 12-24 와 같다.
  사용자: 「지금의 컷신과 패턴들은 이 영상에 나온 걸 모티브로 만든 건데, 전 모델이 좀 단순하게 표현해놓은 부분이 많아. 이를 알맞게 고쳐줘. 특히 페이즈 전환(빨간색 배경으로 바뀔 때) 시의 연출이 좀 밋밋하니까 신경써서 만들어줘.」
  패턴의 순서 · 타격의 틱 · 피해 · 판정 · 예고의 시점은 12-24 와 같다.
  - 전장: 무릎 높이의 은빛 억새밭, 비석 두 장 사이의 큰 달, 돌계단, 검은 장대숲, 낮은 안개. 억새는 바람에 물결치고 큰 공격에 둥글게 베였다가 천천히 다시 자란다. 2페이즈에는 들과 하늘과 달이 붉어진다.
  - 2페이즈 전환: 맞댄 칼에서 별빛과 번개가 튀고, 갓의 챙이 화면을 쓸고 지나간다. 꽃잎 한 장이 화면을 채우고, 화면이 사선으로 갈라지며, 은빛 들이 홍련에게서 플레이어 쪽으로 붉게 물든다. 대사 · 길이 · 건너뛰기는 그대로다.
  - 칼빛: 넓은 자홍 초승달이 되었고 테의 색이 종류를 알린다(3.2절). 벤 자리의 억새가 물들고, 센 공격에서는 몸이 빛난다. 2페이즈의 분신은 유리 상자 같던 몸이 속이 찬 빛이 되었고 실과 가루로 흩어진다.
  - 예고 · 패링 · 닷지 · 피격: 노랑 · 보라 · 파랑 예고를 크고 또렷하게 다시 그렸다. 퍼펙트 패링은 화면이 접점에서 번지며 주황 빛과 금빛 번개가 서고, 퍼펙트 닷지는 빗나간 홍련이 붉게 물든다. 맞으면 화면 가장자리가 붉어지고, 체력이 4분의 1 아래면 모서리가 뛴다.
  - 등장: 꽃잎 하나를 따라가는 화면, 달 속의 검은 윤곽, 큰 달 앞의 걸음, 안개 속으로 솟았다가 내려와 땅을 치는 도약, 챙 아래의 입에서 세운 칼까지 이어지는 화면으로 새로 찍었다(컷 23개 → 17개). 대사 셋(6 · 7 · 8번)이 조금 늦게 나온다. 길이와 건너뛰기는 그대로다.
  - 홍련이 말하는 동안 입이 움직인다(글자의 모음을 따라 벌리고 다문다). 빛이 된 몸과 눈을 감은 얼굴은 빼고, 컷신과 전투에서 같다. (12-24d 에서 없앴다)
  - 반격과 엔딩: 칼이 부딪힐 때마다 금빛 섬광과 번개와 불똥이 튀고 두 사람이 그 빛에 물든다. 반격은 여덟 번 끊기던 화면을 긴 화면 넷으로 이었다. 엔딩은 비석 사이의 붉은 달 앞에서 벌어지고, 공중의 맞부딪힘은 하늘을 배경으로 한 가까운 화면이다. 착지하면 음악이 멎고 바람만 남는다.
    마지막에는 챙이 내려와 홍련의 눈을 가린 채 어두워진다. 대사 · 길이 · 판정은 그대로다.
  - 패턴 하나하나의 모습(필살기 · 원참 · 낙참 등)은 다음 판에서 고친다.
  - 버스트 스킬의 작은 고침 셋: 같은 순간에 두 번째 버스트가 나가지 않던 것, 연출이 시작될 때 남던 붉은 몸빛, 조작 문서.
  - 12-24 앞의 판으로 지은 월드에서도 관문 옆의 바위 턱을 딛고 넘어가지 못한다(`field/gate/ledge`).
- **12-24** 버스트 스킬(사용자). **새 리소스팩 12-24**: 데이터팩과 함께 바꾼다. 월드는 그대로 쓴다. 조작: 왼쪽 Shift + 숫자 1 ~ 4(11.8).
  **12-23c ~ 12-23e 에서 올라왔으면 키 설정에 두 가지를 더한다: 「단축 바 슬롯 2」 = 왼쪽 Shift, 「단축 바 슬롯 8」 = 2**(우클릭을 「단축 바 슬롯 9」에 둔 설정이면
  「단축 바 슬롯 8」 = 왼쪽 Shift 하나). 지정하지 않으면 바로 앞에서 쓴 번호(베타든 버스트든)의 버스트 스킬은 나가지 않고 닷지만 된다. 규칙과 값: 3.1절, `tools/dev/plan/split/skills.md` 10절.
  - 1 퍼니싱 엣지(세 칸): 한 바퀴 돌며 둘레를 크게 베고 넘어뜨린다. 2 라이징 브레이크(세 칸): 높이 뛰어올라 내려찍는다. 균형치를 두 칸 깎고 넘어뜨린다. 3 오버 드라이브(세 칸): 빠르게 한 바퀴 베어 적의 공격을
    끊고, 20초 동안 근접 공격력과 평타의 속도가 35 % 오른다. 4 템페스트(네 칸): 수많은 검광으로 둘레를 벤 뒤 넘어뜨린다. 동작 내내 무적이고 체력을 최대 35 % 회복한다.
  - 1 ~ 3 은 베타 스킬처럼 슈퍼아머다. 1 · 2 · 4 는 홍련이 방금 넘어졌다 일어났어도 다시 넘어뜨린다.
  - Shift 를 누르고 있으면 오른쪽 아래의 안내가 버스트 쪽으로 바뀌고 소모량이 보인다. 오버 드라이브의 남은 시간은 BU 게이지 위의 붉은 줄이다.
  - 옛 맵의 보스 · 캐릭터에서 남은 파일을 데이터팩에서도 지웠다(사용자; 리소스팩은 12-23e 에서 지웠다): 함수 422개와 블록 태그 6개, 도구 289개(zip 으로 0.2MB 남짓. 버스트 스킬이
    더해져 전체는 11.1MB 로 전과 비슷하다). 전투의 틱마다 도는 명령도 줄었다. 게임의 내용은 같다. 12-23e 부터의 리소스팩에는 옛 게임 `roguelike` 가 쓰던 그림이 없다: 그 월드를 열 때는 예전 리소스팩(12-13c)을 쓴다.
- **12-23e** 홍련의 대사를 새 모양으로 그린다(사용자): 금빛 이름 「홍련」, 연꽃이 있는 가는 줄, 흰 대사. 컷신에서는 화면 아래, 전투 중에는 체력바 아래에 나온다. 글자 크기는 GUI 배율과 관계없이 같다.
  대사의 글과 나오는 때는 그대로다. 옛 맵의 보스 · 캐릭터에서 남은 파일을 지웠다(사용자): 리소스팩은 zip 13.4MB → 2.0MB(파일 6,827 → 2,395개). 게임의 내용은 같다.
  높은 데서 떨어져 착지하면 화면이 기울고 다치는 소리가 나던 것을 없앴다. **새 리소스팩 12-23e**: 데이터팩과 함께 바꾼다. 월드는 그대로 쓴다.
- **12-23d** 홍련의 대사 23줄(등장 · 2페이즈 전환 · 엔딩 · 전투 중 한 줄)이 다시 나온다. 12-23 에서 게임 안의 글자를 지울 때 원작의 대사까지 지운 것을 되돌렸다. 글과 나오는 때는 12-22g 와 같다.
  주는 피해와 받는 피해가 모두 1.5배다(사용자; 3절). 사망 화면의 「사망했습니다!」와 「돌아가기」도 12-22g 그대로 되살렸다(사용자). 다른 글자(안내 · 이름 · 건너뛰기 안내)는 그대로 비어 있다. 리소스팩은 12-23 그대로.
- **12-23c** 베타 스킬이 「우클릭 + 숫자」를 함께 눌렀을 때만 나간다. 우클릭만으로는 누르고 있어도 아무것도 나가지 않고, 추가타도 같은 조합을 한 번 더 눌러야 나간다. 전에는 1번을 고른 채 우클릭을 누르고
  있으면 추가타까지 저절로 나갔다. **키 설정에서 「단축 바 슬롯 1」을 마우스 오른쪽 버튼으로, 「단축 바 슬롯 9」를 1 로 지정한다**(11.8). 패링 키는 F(기본)로 적었다. 실드 브레이커가 듀얼 브레이커로 바뀌는 데 필요한 홀드 시간을
  0.2초에서 0.35 ~ 0.5초로 늘렸다: 짧게 누른 것이 홀드로 읽히던 것을 고쳤다. 리소스팩은 12-23 그대로.
- **12-23b** 크리에이티브에서 첫째 핫바 칸이 아니면 공격 · 패링 · 스킬 2 ~ 4 가 나가지 않던 것 고침(크리에이티브만 핫바의 나머지 칸을 비워 두었다. 「단축 바 슬롯 9」를 공격 키에 함께 지정하면 공격이 아예 되지 않았다).
  리소스팩은 12-23 그대로.
- **12-23** 베타 스킬 · 에너지 · 넉다운 · 새 HUD, 게임 안의 글자 지움. **새 리소스팩 12-23**: 데이터팩과 함께 바꾼다. 월드는 그대로 쓴다.
  - 베타 스킬(사용자): 우클릭 + 숫자 1 ~ 4. 1 세 번 찌르기와 한 번 더, 2 크게 베기와 왼손으로 되돌려 베기, 3 공중제비 차기(누르고 있으면 힘을 모아 두 번), 4 서로 수직인 빗금 검기 둘과 세로 검기. 적의 공격을
    끊고, 쓰는 동안은 맞아도 넘어지지 않으며 피해를 절반만 받는다. 규칙과 값: 3.1절, `tools/dev/plan/split/skills.md`.
  - 에너지: 퍼펙트 패링 · 평타 2타와 4타 = 베타, 퍼펙트 닷지 = 버스트. 버스트 스킬 자체는 다음이다.
  - 넉다운: 홍련의 강한 타격에 맞으면 넘어진다. 5초 뒤 천천히, 스페이스바로 빠르게 일어난다. 홍련과 공터의 몹도 넘어지고 3초 뒤에 일어난다.
  - HUD: 왼쪽 아래에 BU · BE · HP, 오른쪽 아래에 스킬 네 개(닷지 키를 누르고 있으면 버스트 쪽). 바닐라의 핫바 · 경험치 · 방어력 · 허기 · 공기와, 컷신 중에
    숫자 키를 누르면 열리는 관전자 메뉴는 보이지 않는다.
  - 글자(사용자: 「지금 게임에 들어가있는 글자들이 너무 AI티 나니까 다 지우고 나중에 내가 넣으라는 대로 넣어」): 안내 · 대사 · 제목 · 이름 · 버튼 · 툴팁을 모두 지우고 넣을 자리만 남겼다(11.4).
    컷신 건너뛰기(점프 길게)는 글 없이 그대로 된다. 클리어한 뒤에는 버튼이 없다: 경기장을 걸어 나갔다 들어오거나 `/trigger flRetry` 로 다시 한다(11.1).
    쓰러진 뒤의 검은 방에서는 아바타 아래의 글 없는 밝은 판이 돌아가기 버튼이다: 겨누면 붉어지고, 클릭하면 일어난다(11.8).
  - 검은 방 안을 바닐라의 구름이 지나가던 것을 없앴다(이 팩의 하늘에는 구름이 없다).
  - 우클릭 닷지는 없앴다(닷지는 「달리기」 키 하나).
- **12-22g** 홍련 컷신의 흠 고침. **새 리소스팩 12-22g**: 데이터팩과 함께 바꾼다(모자 · 칼집 모델과 칼 궤적의 끝 그림이 바뀌었다). 월드는 그대로 쓴다.
  - 12-22f 의 컷신을 진짜 클라이언트로 녹화해 훑고, 눈에 걸리는 곳 80여 군데를 고쳤다. 장면의 순서 · 길이 · 컷의 수 · 대사 · 패턴 · 판정은 그대로다. 규칙: `tools/dev/plan/split/scarlet_motion.md` 1.3.
  - 모자: 챙 끝의 구슬 줄과 머리카락이 챙을 뚫고 나오던 것, 벗은 모자가 풀 속이나 머리에 파묻히던 것, 다시 쓸 때 머리를 지나가던 것.
  - 손과 물건: 술병을 손이 닿기 전에 들고 주먹을 지나가게 마시던 것, 술 따르는 모습이 등에 가려 보이지 않던 것(이제 앞에서 보인다), 잔을 달에 드는 장면에서 주먹이 잔을 가리던 것, 빨간 꽃잎이
    손바닥이 아닌 허공에 떠 있던 것. 따르는 술이 보이지 않던 것, 술병이 손에 잡히는 순간 한 틱에 기울던 것, 술병과 잔의 면 사이로 땅이 비치던 것.
  - 칼: 뽑기 전 손이 떨리고 칼자루가 팔을 지나가던 것, 뽑은 칼이 챙을 가르던 것, 칼집이 한 틱에 다리 쪽으로 튀거나 뒤집히던 것, 머리 위로 내리치는 칼이 플레이어의 막은 칼을 지나가던 것, 높이 든 칼이 자기 모자를 뚫거나 모자에 가리던 것.
  - 몸: 엔딩에서 돌아설 때 몸과 자리가 서로 다른 쪽으로 돌던 것, 플레이어의 무릎이 한 틱에 꺾이던 것, 도약하고 내려선 손이 장화 속에 있던 것.
  - 카메라: 반격 장면에서 붉은 뿌리가 화면을 덮던 것(두 사람 둘레의 뿌리를 장면 동안 치운다), 얼굴이나 달이 챙에 가리던 것, 술 마시는 장면에서 챙이 실처럼 보이고 잔이 주먹에 가리던 것(이제 앞쪽 왼편에서 본다).
  - 이펙트: 칼을 뽑을 때의 초승달과 먼지가 칼과 떨어져 카메라 앞을 막던 것, 엔딩에서 큰 분홍 꽃잎이 화면을 덮던 것, 마지막에 바닐라의 죽는 연기가 피어오르던 것, 플레이어의 돌진에 홍련의 잔상이 나오던 것, 칼의 흰 반짝임이 꺼진 뒤 먼지 네 알이 손 위에 남던 것,
    마지막 결투의 근접 장면에서 치워 둔 뿌리가 보는 앞에서 다시 나타나던 것(금빛 섬광 아래에서 돌아온다).
    분신의 돌진 궤적은 거리에 맞춰 짧아지고 앞끝이 흐려진다(전에는 플레이어를 뚫고 지나갔다). 사라졌다 나타날 때 옛 자리에 한 순간 비치던 것도 없앴다.
- **12-22f** 홍련의 동작과 이펙트를 지금 몸에 맞게 · 버그 고침. **새 리소스팩 12-22f**: 데이터팩과 함께 바꿔야 한다(옛 리소스팩에는 새 궤적 그림이 없어서 보라색 · 검은색
  조각으로 보인다). 월드는 그대로 쓴다.
  - 사용자: 「모델이 바뀌었으니 홍련의 모션이나 이펙트도 큰 틀은 바꾸지 말고 수정해줘」. 패턴, 베는 횟수와 방향, 판정과 피해, 예고의 시점, 패턴의 길이는 12-22e 와 같다. 설계와
    규칙: `tools/dev/plan/split/scarlet_motion.md`.
  - 동작: 자세에서 자세로 툭툭 끊기던 것을, 발을 딛고 허리 · 가슴 · 팔 · 칼의 차례로 이어지게 다시 만들었다(서기 · 걷기 · 옆걸음 · 모든 공격 · 분신의 연속 베기 · 휘청임). 걸을 때 디딘 발이
    미끄러지지 않고, 연속 베기에서는 걸어 들어가며 벤다. 마지막 타를 다 휘두른 다음에 다섯 틱에 걸쳐 걷기로 이어진다.
    2페이즈에서 미끄러져 다가오다 어떤 공격으로 들어가든, 그리고 고리 베기에서 필살기로 이어질 때, 칼이 한 틱에 반 바퀴 가까이 튀던 것도 네 ~ 일곱 틱에 걸친 한 동작으로 폈다.
    경기장 가장자리에서 옆걸음이 막히면 제자리걸음을 하던 것을, 비스듬히 비켜 걷거나 반대쪽으로 돌게 했다(`ai/strafe`). 컷신은 칼이 몸을 지나가던 곳과 툭 튀던 곳만 고쳤다.
  - 칼 궤적: 칼이 지나간 면과 정확히 맞고, 칼과 같은 틱에 나온다. 전에는 한 틱 늦고 조각 사이가 벌어져 보였다. 단색 판이던 그림을 흰 테에서 제 색으로 물들며 사라지는 빛으로 다시 그렸다.
    색의 뜻(흰 금색 = 막을 수 있음, 노랑 · 보라 · 파랑 = 못 막음)은 그대로이고, 한 번 벤 칼은 끝까지 그 타의 색이다. 화면이 잠깐 밀릴 때도 조각이 칼보다 앞서거나 엉뚱한 곳에서
    번쩍이지 않는다. 돌진하며 베는 자광 십자참의 초승달은 세 토막으로 끊기지 않고 하나로 이어진다. 반격 장면과 마지막 결투에서 플레이어의 칼빛도 플레이어의 칼이 지나간 길에 놓인다.
  - 다른 이펙트: 세워 놓은 빛이 흙빛으로 어둡게 보이던 것을 어느 쪽에서 봐도 제 밝기로 나오게 했다. 맞으면 몸을 비스듬히 가르는 붉은 베임이 나오고, 도약 · 착지 · 돌진에는 발밑의 먼지와
    날리는 꽃잎이 생겼다. 패링 신호의 별은 얼굴을 가리지 않고 칼 위에 뜬다. 막을 수 없는 공격의 노랑 · 보라 · 파랑 예고도 얼굴과 가슴을
    가로지르지 않고 등 뒤에서 몸 둘레로 보인다. 공중에 몇 초씩 떠 있던 입자와 화면 바로 앞을 막던 꽃잎은 없앴다.
  - 버그:
    - 홍련의 대사가 화면에서 사라지지 않던 것.
    - 웅크리기 키를 한 번이라도 누르면 그 뒤로 E 패링이 듣지 않던 것.
    - 엔딩에서 칼을 칼집에 넣은 뒤에 맨칼이 가슴 앞에 5초쯤 떠 있던 것, 인트로에서 술병과 잔이 손과 바위 사이에 하나 더 떠 있던 것(숨긴 부품에 긴 이동이 걸려 숨김이 늦게 먹었다).
      바위 위의 술병과 잔은 홍련이 드는 것과 같은 모양으로 바꿨다(전에는 바닐라 물약과 그릇이었다).
    - 반격 장면이 시작될 때 플레이어의 칼이 1초 남짓 얼굴을 지나 떠오를 수 있던 것, 컷신을 건너뛴 뒤 몸의 부품이 제자리로 천천히 모일 수 있던 것.
    - 인트로의 근접 화면에서 홍련의 팔꿈치 소매가 깜빡이던 것.
- **12-22e** 처음부터 다시 하기 · 움직이면서 칠 때의 다리 · 칼 쥐는 법 · 방향 전환. 리소스팩은 12-22d 그대로 쓴다.
  - `/function rlk:reset`(사용자): 맵을 처음부터 다시 한다. 공터 싸움 · 홍련전 · 컷신 · 사망 공간 · 클리어 화면 · 맵을 짓는 중 어디서 불러도 된다(11.9). 전에는 전투를 접고 플레이어의
    상태만 처음으로 하는 함수라 진행과 자리는 그대로였다. 클리어 화면의 [처음부터]도 이것을 쓴다. 겹치던 `flow/test/reset` · `flow/restart` 는 없앴다.
  - 움직이면서 칠 때의 다리(사용자): 전에는 다리가 걷던 그대로라 3타의 한 바퀴에서 허리만 돌았다. 타마다 걸음을 새로 만들었다: 1 · 2타는 내딛고, 3타는 한 발을 축으로 다리까지 한 바퀴
    돌고, 4타는 뛰어올라 내려선다. 앞 · 옆 · 뒤 · 대각선 여덟 방향 모두 디딘 발이 땅에 붙어 있다. 공중에서 칠 때도 다리가 몸을 따라 돈다. 서서 칠 때의 동작과 판정 · 속도는 바꾸지 않았다
    (`tools/dev/plan/split/avatar.md` 1.1).
  - 칼 쥐는 법(사용자: 「검을 거꾸로 잡고 있어서 좀 어색함」): 서기 · 달리기 · 공중 · 닷지 · 움찔에서 칼날이 뒤로 눕던 것을 앞으로 나오게 바로 쥐었다. 네 타의 치는 자세는 그대로다(1.3).
  - 칼 든 팔(사용자: 「걸을 때 칼 들고 있는 오른손 팔 각도가 너무 각져. 적당히 120도이상으로 폈으면 좋겠어」): 걷기 · 되돌아서기 · 점프에서 63 ~ 97도로 접혀 있던 팔꿈치를 127 ~ 141도로 폈다(1.3).
  - 방향 전환(사용자: 「너무 빨리 움직여서 부자연스러워. 방향을 전환하는 모션도 넣으면 자연스러워질 것 같아」): 전에는 달리는 다리 위에서 몸이 한 틱에 45도씩 돌고 속도도 누른 틱에
    반대로 바뀌었다. 이제 몸이 천천히 돌기 시작해 부드럽게 끝나고, 되돌아설 때는 발을 앞에 딛고 몸을 낮춰 도는 동작이 나온다. 속도는 네 틱에 걸쳐 바뀐다. 닷지 · 평타 · 패링은 전처럼
    누른 틱에 시작한다(1.2).
  - 평타 · 가드 · 닷지 · 움찔이 끝나 서기로 돌아올 때 칼이 손안에서 반 바퀴 휙 돌던 것을 없앴다(1.3).
  - 사망 공간에서 돌아올 때 그 자리의 청크가 아직 읽히지 않았으면 검은 화면에서 기다린다(길어야 3초; `player/death/wait`). 전에는 드물게 죽은 자리를 잠깐 거쳐 갔다.
- **12-22d** 아바타 리그 · 전투 조작감 · 새 칼(설계와 값: `tools/dev/plan/split/avatar.md`). **새 리소스팩 12-22d**: 옛 리소스팩(12-13c)으로도 돌지만 칼이 옛 모양으로 보인다.
  - 아바타: 마네킹 대신 스킨을 입힌 디스플레이 리그 11개. 서기 · 달리기 · 공중 · 4타 콤보 · 가드 · 닷지 셋 · 움찔 · 칼 넣기 동작을 새로 만들고, 달리면서 치면 다리는 계속 달린다.
    칼 궤적, 맞을 때 붉은 번쩍임, 마지막 행동 5초 뒤 칼을 등에 멤.
  - 칼: 스커크의 날개 달린 칼 대신 단순한 곧은 양날 칼(`tools/player_sword.mjs`). 손 · 등 · 컷신 배우 · 사망 장면이 모두 같은 모델이다. 퍼펙트 패링 때 칼의 빛은 마법 부여
    반짝임으로 낸다: 전에는 노란 껍데기를 덧씌웠는데, 아이템은 면의 방향에 따라 어두워져서 탁한 올리브색으로 보였다. 반짝임 텍스처는 리소스팩에서 금빛으로 바꿨다(모든 아이템에 걸리지만
    이 팩에 마법 부여 아이템은 없다).
  - 사망 공간에서 움직일 수 없다(사용자): 보이지 않는 받침에 앉혀 이동 · 점프 · 닷지 키가 듣지 않는다(`player/death/seat`). 전에는 0.2칸씩 밀리고 점프하면 떠올랐다. 둘러보기와 버튼
    조준은 된다. 개발자 모드에서 「돌아가기」가 눌리지 않던 것, 사망 공간에서 `rlk:fix` 로 되살리면 흙길 아래로 빠지던 것도 고침.
  - 조작감: 누른 틱에 동작이 시작된다(판정 2 · 2 · 3 · 5틱). 빨리 누른 클릭 · 닷지 · 점프를 기억했다가 이어 준다. 닷지 · 패링은 평타를 언제든 끊는다. 칠 때의 느려짐은
    그대로다(75 %, 0.3초). 서서 치면 앞의 적에게 다가가며, 몸이 앞의 적을 향한다. 맞았을 때 밀림은 반 칸으로 줄고 위로 튀지 않는다.
  - 이동: 걷기 · 방향 바꿈 · 멈춤 · 닷지 · 전진이 화면에 한두 틱 늦게 보이던 것을 고침(클라이언트가 자리를 재생하는 방식에 맞춤: `avatar.md` 3절).
  - 검토에서 나온 것까지 고침: 흙길이나 턱 앞에서 서서 치면 한 칸 튀던 것, 등 뒤의 적 때문에 앞의 적에게 다가가지 않던 것, 닷지 중에 누른 타가 누르고 있는 방향과
    다른 쪽으로 튀던 것, 퍼펙트 패링의 멈춤에 누른 닷지가 잊히던 것, 흙길에서 밀리지 않던 것, 공중에서 죽고 돌아오면 혼자 한 번 뛰던 것. 먼 순간이동 직후 아바타가 2칸 위에서
    떨어지거나 멀리 날아갈 수 있던 것(월드에 두던 방향 표식 `rlk_vmk` 를 없앰: `view/dir_at` · `view/new`). 패링 · 닷지의 박자 중에 저장하고 나가면 굳은 몹 · 몸의 빛 · 시야 · 남은
    닷지가 이어지던 것.
  - 진짜 26.3 클라이언트로 처음부터 끝까지 보고 고친 것(봇으로는 보이지 않던 것): 공터의 몹이 투명해서 든 무기 · 머리 장식만 떠 보이던 것(허스크 → 좀비, 11.3),
    월드를 다시 열면 체력이 한 번 바뀔 때까지 체력 막대가 비어 있던 것(`player/hud/setup`).
  - 클라이언트 화면에서 잰 조작 지연(누른 때부터 화면이 바뀐 첫 프레임까지, 12-22c → 12-22d): 걷기 시작 145 → 68 밀리초, 닷지 94 → 48 밀리초(4 ~ 5번씩 잰 평균). 키를 뗀 뒤 미끄러지는
    거리 0.81 → 0.39칸, 닷지 중 멈칫하는 시간 82 → 21 밀리초.
  - 시험 도구 `tools/dev/avatar/`: 서버가 보낸 패킷으로 클라이언트 화면의 아바타를 그린다. `tools/dev/client/`: 진짜 클라이언트를 화면 없는 기계에서 켜고 조종 · 녹화 · 측정한다.
- **12-22c** Shift 닷지 · 검증 고침(첫 판을 실제 서버에서 네 갈래로 다시 본 결과): 닷지 = 「달리기」 키, 달리기 없음, 첫 접속 키 설정 안내(11.8).
  홍련 피해 `atkMul` 323 → 145(회복 수단이 없어 보통 플레이어가 이기지 못함: 3절). 홍련전 중에 저장하고 나갔다 다시 열면 전투가 이어짐(전에는 취소되고 굳은
  홍련이 남음). 클리어한 월드를 다시 열면 버튼 줄이 다시 나오고, 경기장을 나갔다 들어가도 다시 싸움. 제목의 따옴표 · 초록 글씨, 오른쪽의 빈 「스택」 상자, 바닐라 제작법
  알림, 흙길에서 닷지할 때 한 칸 튀던 것, 아랫줄이 한 틱 만에 지워지던 것, 노는 중 평화로움으로 바꾸면 몹이 사라지던 것을 고침. 첫 공터의 허스크는 한 번에 하나씩 베고
  겹쳐 서지 않음, 수련 검객 체력 120 → 240, 우두머리 균형치 4칸 · 체력 900 · 피해 36 → 16. 흙길을 막던 바위를 치움(맵이 조금 바뀜: 지어진 월드는 그대로 써도 됨).
  마우스 휠로 빈 칸을 골라도 공격 · 패링이 됨. 검토 둘(코드 · 새 월드에서 클리어까지 한 번에)에서 나온 것까지 고침.
- **12-22b** 첫 접속 걷기 고침: 새 월드에서 맵이 지어질 때까지 이동 키를 누르지 않으면 걷지 못하던 것(다시 접속하기 전까지; [처음부터] 뒤에도 같음).
  원인은 먼 순간이동이 이동 방향 표식 `rlk_vmk` 를 옛 자리에 두고 가 그 청크와 함께 내려간 것. `view/sync` 가 표식도 옮기고, 없으면 `view/tick` 이 새로 만든다.
- **12-22** 첫 판: `roguelike/` 12-13d 에서 홍련만 남김(1절), 야생 골짜기 맵 + 돔 없는 `hr_field`(`tools/dev/plan/split/map.md`), 흐름(11절),
  고정 스탯(3절). 공터를 깰 때와 홍련전에 들어설 때 체력 가득. 리소스팩 12-13c 그대로.
