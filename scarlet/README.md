# 홍련 단독 전투 팩 (rlk · `scarlet/`)

`roguelike/` 를 복사해 **특수 보스 홍련(모듈 `boss/scarlet`, 경기장 `hr_field`) 한 판만** 남긴 데이터팩. 마인크래프트 26.3(포맷 121).
네임스페이스는 그대로 `rlk` 다(두 팩을 한 월드에 함께 넣지 않는다). 사용자가 정한 범위는 `roguelike/tools/dev/plan/split/hr_split.md`.
이 팩은 `roguelike/` 에 기대지 않는다(생성기 · 시험 도구 포함). `roguelike/` 는 이 팩 때문에 바뀌지 않는다.

## 1. 무엇이 빠졌나

- 원신 전투 요소: 원소 부착 · 원소 반응 · 달 반응 · 공허(`element/`), 캐릭터 7명의 킷(스킬 · 폭발 · 에너지 · 입자 · 생명의 계약)
- 성장 · 재화: 레벨 · 경험치 · 스탯 아이템 · 각인 · 레벨 업 선택 · 상점 · 드롭 · 골드 · 사파이어 → **고정 스탯**(3절)
- 진행: 방 · 런 · 노드 · 균열 · 미니맵 · 로비 · 도감
- 다른 보스 · 중간보스 전부, 1~3챕터 커스텀 몹(`cm/`)
- 홍련 보상 이벤트(화무십일홍 · 월하대작)와 그 후일담(`seq/event`, `ev/*`, 대사 24 · 25, 시험 90~92): **지웠다**. 엔딩은 마지막 자세(H)를
  잠깐 붙잡은 뒤 검은 화면으로 가고, 그 아래에서 카메라를 돌려준다(`api.END_TAIL`: H+8 검게, H+16 해제, 레지스트리 `death` 1390).
  그다음 처치 제목과 흐름 훅 `rlk:flow/on_clear`(클리어 화면은 흐름 레인 몫). 보상 훅(`rwHook`)은 없다.
  - 생성기 계약 때문에 남은 것(아무도 부르지 않음): 홍련 리그의 동작 `ev_give` · `ev_toast` · `ev_leave`(리그 생성기가 `ev_give` 29틱에서
    던지는 검의 자리를 잰다), 배우 동작 `coda`(`char/cine/c/coda`), 효과 킷의 `ev_*` 프리셋 · 소리
- 던전 균열의 흔적: CS0 첫 장면의 「닫히는 균열」(효과 킷 `arrive_rift`)은 부르지 않는다(프리셋만 남음). 사망 공간의 「각성」 버튼(사파이어
  부활 자리)과 연출 카메라 해제 때의 「사파이어 +」 줄은 지웠다
- 홍련 안의 원신 접점(생성기 `tools/mboss_scarlet/*` 에서 고침):
  - 타격 원소(번개)는 물리 0 이 되었다. 저항 `{"*":10}` 은 없앴다.
  - A6 발동 훅 `#a6q` 은 남았지만 아무도 켜지 않는다.
  - 균형치는 퍼펙트 패링 1 만 깎는다(폭발 · 반응 몫 없음). `bal/hit` 은 그대로 부를 수 있다.
  - 퍼펙트 패링 보상(스킬 쿨 −1초)은 빈 훅 `rlk:player/def/hook/pp_reward` 가 되었다.

## 2. 남은 시스템과 폴더 (`data/rlk/function/`)

| 폴더 | 내용 | 손 / 생성 |
|---|---|---|
| `mboss/` | 보스 엔진: 레지스트리(홍련 하나) · 시작 · 정리 · 타격 · 위험 지대 · 투사체 · 연출 카메라 · 시험 명령 | `build_mboss_core.py` |
| `mboss/arena/`, `mboss/ar/` | 경기장 `plaza`(n 0, 쓰는 보스 없음) · `hr_field`(n 5): 짓기 · 확인 · 청크 고정 | `build_mboss_arena.py` (`ar/` 는 core) |
| `boss/scarlet/` | 홍련 모듈(패턴 · AI · 보호막 · 궁극기 · 컷신 · 엔딩) / `rig/` 리그 / `fx/` 효과 킷 | `build_mboss_scarlet.py` / `build_scarlet_rig.mjs` / `build_mboss_hr_fx.py` |
| `boss/test/` | 시험 별칭 `special` · `pattern` · `lock` · `kill` · `abort` · `stop` | `build_mboss_core.py` |
| `bossui/` | 리소스팩 보스바 | `build_bossbar.py`(`--resourcepack`, `regen_all.sh` 밖: 6절) |
| `bal/` | 균형치 · 그로기 | `build_balance.py` |
| `player/def/` | 패링(F) · 닷지(우클릭) · 박자 / `fx/g/` 글리프 명령 | 손 / `build_combat_fx.py` |
| `player/` | 고정 스탯 · 체력 · 피격(`take_damage` · `hit_in`) · 넉백 · HP 액션바 · 공격 중 이동 규칙(`swing/`) · 사망 연출(`death/`) · 접속(`join/`) | 손 |
| `combat/` | 평타 입력 · 2타 콤보 · `combat/apply`(물리만, 원소 · 레벨 보정 없음) · 데미지 숫자 | 손 |
| `char/` | 루미네 하나(`lumine/def`: 한손검, 1타 100 % · 2타 120 % 물리) | 손 |
| `char/motion/`, `char/cine/` | 아바타 동작 · 사망 동작 · 박자 동작 / 컷신 배우 | `build_player_rig.mjs`(beat · cine · locomotion 포함) |
| `view/` | F5 위쪽 시점 · 아바타 · 몸의 규칙 | 손 |
| `mob/` | 몹 공통층(체력 · 체력바 · 경직 · 넉백 · 방패). 커스텀 몹은 없다(8절) | 손 |
| `flow/` | 흐름 훅 3개(5절) | 손(빈 자리) |
| `snd/` `help/` `util/` `dev/` | 효과음 묶음 · 명령 도움말 · 도구 · 개발자 모드(`dev/toggle` · `dev/refill`) | 손 |

몸의 규칙(보스와 겹치지 않음)은 `mboss/`(생성) 와 `view/` 에, 공격 중 이동 규칙은 `player/swing/` 에 있다. 몹 상자(`tick.mcfunction` 의
`x=-192,dx=1280,…` 세 줄)는 `roguelike/` 그대로다.

## 3. 고정 스탯 (`load.mcfunction` 「고정 스탯(조절 지점)」)

| 값 | 상수 | 적용 |
|---|---|---|
| 플레이어 최대 체력 268 · 공격력 18 · 방어력 38 | `#stHp` · `#stAtk` · `#stDef tmp` | `player/stats` → `maxHealth` · `atk` · `def` |
| 치명타 확률 10 % · 치명타 피해 150 % | `#stCrC` · `#stCrD tmp` | `critChance` · `critDamage` |
| 이동 속도 · 공격 속도 100 % | (고정) | `moveSpeed` · `atkSpeed` |
| 방어 상수 K = 160 | `#defK tmp` | 받는 피해 = 원피해 × K / (K + 방어력) (`player/take_damage`) |
| 평타 계수 1타 100 % · 2타 120 % | `char/lumine/def` 의 `na1` · `na2` | `combat/find_immediate` |
| 홍련 체력 5049 · 공격 12 · `dmgMul` 135 % · `atkMul` 323 % | `tools/mboss_registry.json` | 보스 원피해 = 12 × 패턴 계수 × 135 % × 323 % |

기준은 홍련을 만나는 16레벨 루미네다(옛 레벨 곡선의 값). 예: 보스의 100 % 타격은 12 × 1.35 = 16, × 3.23 = 52, 방어 뒤 42 다.
`player/stats` 는 `player/init` 과 `load`(접속 중인 플레이어)가 부른다. `#stHp` 를 바꾸고 `/reload` 하면 현재 체력도 같은 비율로 맞춘다.

## 4. 전투 시작 · 정리 · 멈춤

- 시작: `function rlk:mboss/sp/start {id:"scarlet"}` (실행자 상관없음).
  - 거절하는 경우: `'player'` 태그 플레이어가 없을 때, 전투 중일 때(`#mbOn mb 1`), 이미 기다리는 중일 때(`#spWait mb 1`). 이때 `#spOk mb 0`.
  - 받으면 `#spOk mb 1` · `#spOn mb 1`. 경기장 청크를 고정하고, 경기장이 지어질 때까지 기다린다(「경기장을 준비하는 중입니다」).
  - 그 뒤 플레이어를 경기장 시작 자리 **880.5 201 31.5 (yaw 180)** 로 옮기고 CS0 부터 시작한다. CS0 은 점프를 20틱 누르고 있으면 건너뛴다.
- 시험 별칭:
  - `/function rlk:boss/test/special {id:"scarlet"}`: 위와 같고, 받으면 `#mbTest mb 1`.
  - `boss/test/kill`: 남은 체력만큼 진짜 타격. 엔딩(1372틱 + 꼬리 16틱, 사망 연출 1390틱)을 거쳐 `flow/on_clear` 까지 간다.
  - `boss/test/pattern {id:…}` · `lock` · `abort` · `stop`(정리만).
- 정리(보상 · 훅 없음): `function rlk:mboss/cleanup`. `rlk:reset` 과 사망 뒤 `player/hook_respawn` 이 쓴다.
- 처치: 몸이 사라지면 `mboss/sp/won` → `sp/won_kill` 순서로 간다.
  - 처치 제목(「홍련 도전 성공」) → (시험이면 시험 끝 줄) → `mboss/forget` → `flow/on_clear`.
- 시험 깃발 `#mbTest` · `#mbForce` · `#mbLock mb` 은 전투가 끝나는 모든 길(처치 · 취소 · `mboss/cleanup`)의 `mboss/forget` 이 0 으로 한다.
  시험 전투가 사망이나 `rlk:reset` 으로 끝나도 다음의 진짜 시작에 남지 않는다.
- 흐름 레인이 알아야 할 점수 · 태그:
  - 엔진 점수: `#mbOn` · `#mbLive` · `#mbKilled` · `#spOn` · `#spWait` · `#spOk` · `#mbTest mb`, 홍련 단계 `#ph hr`
  - 보스 몸 `@e[tag=rlk_mb_body]`: 체력 `mhpC` / `mhpM`
  - 플레이어 태그 `player` · `rlk_seen`
  - 플레이어 점수 `curHealth` · `maxHealth` · `dead` · `dthP`(사망 연출 단계 1 · 2 · 3) · `rlkLeave`
  - 저장소 `rlk:mboss cur`(진행 중인 보스 기록) · `rlk:death ret`(죽은 자리)

## 5. 흐름 훅 (`flow/`)

세 훅 모두 지금은 빈 자리다. 흐름 레인이 채운다.

| 훅 | 부르는 곳 | 실행자 |
|---|---|---|
| `rlk:flow/on_join` | `player/join/first`: 처음 접속했는데 이미 태그가 있음<br>`player/join/rejoin`: 다시 접속<br>`player/join/claim`: 태그를 받음(`reset_one` 뒤)<br>`rlk:load`: 리로드 때 태그 플레이어<br>네 곳 모두 홍련 전투 밖에서만(`#spOn` · `#mbLive` 가 1 이 아닐 때). 전투 중 재접속은 보스 쪽 멈춤 · 재개가 맡는다 | 플레이어, at @s |
| `rlk:flow/on_death` | `player/hook_respawn`: 사망 공간의 「돌아가기」(`death/finish` → `on_respawn`) 또는 바닐라 부활. 진행 중인 전투는 그 전에 `mboss/cleanup` 으로 정리된다<br>`player/death/leave`: 사망 연출 중 밖에서 되살렸고 죽은 자리를 모름 | 플레이어 |
| `rlk:flow/on_clear` | `mboss/sp/won_kill`: 엔딩이 끝나고(검은 화면 아래에서 몸이 사라진 뒤), 처치 제목 다음 | 서버(플레이어는 `@a[tag=player,limit=1]`) |

`on_death` 가 플레이어를 옮기지 않으면 `player/death/out` 이 플레이어를 돌려보낸다. 가는 곳은 죽은 자리이고, 모르면 경기장 시작 자리다.
로비 · 런 실패 · 「다시 하기」는 없다. 그 자리는 모두 이 훅이다.

## 6. 생성기와 빌드 순서

데이터팩 쪽은 한 번에 돌린다: `bash tools/dev/regen_all.sh`. 아래 1~6 을 순서대로 돌리고, 끝에 `check_mboss_pack.py` 를 돌린다.

| # | 생성기 | 데이터팩 출력 | 리소스팩(`--resourcepack <RP>`) |
|---|---|---|---|
| 1 | `tools/build_mboss_core.py` | `mboss/**`(arena 제외) · `boss/test/*` | — |
| 2 | `tools/build_mboss_arena.py` | `mboss/arena/**` | — |
| 3 | `tools/build_mboss_hr_fx.py --skip-rp` | `boss/scarlet/fx/**` · `tools/mboss_hr_fx_manifest.json` | 홍련 효과 그림 · 글꼴 |
| 4 | `tools/build_mboss_scarlet.py` | `boss/scarlet/**`(rig · fx 제외) | — |
| 5 | `tools/build_balance.py` | `bal/**` | 글꼴 `rlk:bal` |
| 6 | `tools/build_combat_fx.py` | `player/def/fx/g/**` | 글꼴 `rlk:cb` |
| — | `node tools/build_scarlet_rig.mjs --datapack . --resourcepack <RP>` | `boss/scarlet/rig/**` · `tools/scarlet_rig_manifest.json` | 홍련 리그 모델 · 텍스처 |
| — | `node tools/build_player_rig.mjs --datapack . --resourcepack <RP>` | `char/motion/**` · `char/cine/**` | 아바타 · 무기 · 배우 모델 |
| — | `build_bossbar.py --resourcepack <RP>` | `bossui/**` | 보스바 글꼴 · 텍스처 |
| — | `build_fade.py` · `build_blank_tex.py` | — | 화면 페이드 · 투명 텍스처 |

생성기 입력:
- `tools/mboss_registry.json`: 보스 1 · 경기장 2
- `tools/mboss_scarlet/*`: 홍련 모듈
- `tools/player_motion/**`: 리그 캐릭터는 없다. `locomotion.json` 의 `characters` 가 비어 있다. 아바타는 루미네 마네킹이고, 배우도 루미네 하나다.

`build_bossbar.py` 는 데이터팩 `bossui/**` 도 쓰지만 리소스팩이 있어야 돌아서 `regen_all.sh` 밖이다. `bossui/` 를 손으로 고치지 말고 이것을 돌린다.
리그 생성기(`build_player_rig.mjs`)는 `regen_all.sh` 밖이다. `tools/player_motion/**` 나 리그 생성기를 고쳤을 때만 돌린다(약 25초).
가지치기 뒤 이 생성기로 만든 리소스팩은 지금 리소스팩과 바이트가 같다. 새 리소스팩 zip 은 아직 만들지 않았다(10절).

## 7. 게이트 (팩 루트 `scarlet/` 에서)

1. `bash tools/dev/regen_all.sh` 가 `failures: 0` 을 낸다. 커밋 뒤 한 번 더 돌리면 `git status --short` 가 비어 있다.
2. `python3 tools/check_mboss_pack.py` 가 `0 problem(s)` 를 낸다.
3. `python3 tools/dev/sim/check_refs.py .` 에서 끊긴 호출이 0 이다. 남는 32줄은 모두 매크로가 만드는 id 의 앞부분이다(`function rlk:x/$(…)`):
   - `char/motion/{,clips/,events/,loco/}` · `char/cine/c/`
   - `mboss/hz/p/{c,r,b}/` · `mboss/pj/{b,h}/`
   - `boss/scarlet/fx/hud/l/` · `player/def/fx/g/t_`
4. grep 검사: 지운 폴더로 가는 호출이 없다. `tick` · `load` 에서 닿는 원소 · 에너지 · 골드 · 경험치 · 아이템 보상 로직이 없다.
5. `RLK_DEV=/home/user/dev bash tools/dev/loadcheck.sh . <tag>` 가 `0 function load failure(s)` 를 낸다. 로그에 `Couldn't load tag` 가 없다.
   서버 준비는 `roguelike/README.md` 0-8 을 본다.
6. 실제 서버 + 머리 없는 플레이어 `Bot` 으로 돌린다(`tools/dev/prof/README.md`). 두 스크립트를 쓴다:
   - `tools/dev/prof/s_scarlet.txt`: 접속 → 시험 시작 → CS0 건너뛰기 → 1500틱 전투 → `boss/test/kill` → 엔딩 → 다시 시작해 죽기
   - `tools/dev/prof/s_scarlet_death.txt`: 전투 중 `player/die` → 사망 공간 → 「돌아가기」 → `/reload`

   로그에 오류 · `Failed` · 예외가 없어야 한다.

## 8. 몹

몹 공통층 `mob/**` 는 남았다: 체력 스코어 · 머리 위 체력바 · 경직 · 넉백 · 클릭 방패 · 바닐라 피격 막기.
커스텀 몹층(`cm/`: 연결 엔티티 · 리그 · 공격 · 1~3챕터 몹)은 엔진에서 깔끔하게 떼어 낼 수 없어 지웠다. 몹 생성기가 마련할 것:

- 몹은 `rlk_mob` 태그의 생명체다. 경기장 · 필드 상자(`tick` 의 몹 상자) 안에 있어야 한다. 처음 틱에 `mob/setup` 을 거친다(체력 `mhp0` → `mhpM` · `mhpC`).
- 플레이어 공격은 `combat/find` → `combat/apply` 가 처리한다. 그로기 · 경직 · 넉백은 공통층이다. 균형치를 깎으려면 몹 쪽에서 `bal/hit` 을 부른다.
- 몹이 플레이어를 때릴 때:
  - 먼저 피해 문맥을 채운다: 공격자에 `rlk_hc_atk` 태그, `#hcK tmp`(공격 종류 1 근접 · 2 투사체 · 3 범위), `#hcC tmp`(등급 0 일반 · 1 정예 · 2 보스).
    `player/def/judge` 가 이것으로 패링 · 닷지를 판정한다.
  - 그 다음 `#cmDmg tmp`(원피해) · `#cmKB tmp`(넉백, 원천 표식 `rlk_plkb_source`)를 채우고, 플레이어로 `player/hit_in` 을 부른다.
- 박자(퍼펙트 패링 · 닷지)가 세계를 멈춘 틱(`#btHold cb 1`)에는 몹 타이머를 멈춘다. 몹 리그를 박자에 맞추려면 `player/def/beat/st/*` 에
  몹 부품 태그를 더한다. 지금은 보스 부품 `rlk_mb_part` 와 투사체 `rlk_mb_pj` 만 있다.
- 튜토리얼 안내 글은 튜토리얼 구역에서만 띄운다. 홍련전 안은 팁 금지다.

## 9. 사용자 규칙 (`roguelike/README.md` 0-6 중 이 팩에 닿는 것, 모두 지킨다)

- 생성된 출력은 손으로 고치지 않는다(생성기 수정 → 재생성).
- 소리는 바닐라 소리만 쓴다.
- `scoreboard players add/remove` 에 음수 리터럴을 쓰지 않는다(26.3 은 그 함수 전체를 읽지 않는다).
- 리소스 id 는 소문자 `[a-z0-9_.-/]` 만 쓴다. 글꼴 비트맵 셀은 256 × 256 px 이하. 텍스트 컴포넌트마다 `font` 를 적는다.
- `summon` 은 execute 의 회전을 물려받지 않는다(방향은 소환 뒤 tp/facing 으로 준다).
- 팁 금지: 홍련전 화면 글자는 이름 · 단계 제목 · 패턴 이름 · 대사 · 숫자 · 실제 게임 문구 · 즉사기 경고 · 시스템 안내만.
- 텔레그래프 규칙, 바닥 아래로 내려가지 않기, 블록 속 텔레포트 금지, 디스플레이 NBT 는 자세를 주는 틱에 쓰기(0-6 원문).
- 모델 이름 · ID 는 커밋 · 코드 · 문서 어디에도 쓰지 않는다. `wip/*` 가지는 push 하지 않는다.

## 10. 열린 항목

- 흐름 훅 3개가 비어 있다. 흐름 레인 몫: 시작 화면 · 직선 필드 · CS0 앞 진행 · 클리어 화면 · 「경기장 입구에서 부활」(on_death).
- 새 전투 요소가 없다. 핫바 1~8번은 비어 있다. A6 훅 `#a6q` 과 퍼펙트 패링 보상 훅 `player/def/hook/pp_reward` 는 아무것도 하지 않는다.
  요소가 정해지면 `hrfair`(`tools/dev/sim/hr/review/bal/`)로 체력 · 피해를 다시 맞춘다.
- 몹 생성기가 없다(8절). 튜토리얼 몹 4종은 새로 만든다.
- 아바타는 루미네 마네킹이다(스킨 디스플레이 리그가 아님). 사용자 스킨은 아직 없다.
- 리소스팩: 이 팩이 쓰는 몫만 잘라 낸 새 zip 은 아직 없다. 지금 리소스팩을 그대로 쓴다.
- `plaza` 경기장(n 0)은 레지스트리 형식 때문에 남았고, `load` 가 늘 그 청크를 고정한다. 쓰는 보스가 없으니 빼도 된다.
- `tools/dev/sim/` · `tools/dev/plan/` 은 `roguelike/` 에서 그대로 옮긴 시험 도구 · 문서다.
  - 지운 시스템의 스위트(ap · ar · az · ch2 · ch3 · it · mb* · navia · rd · tele · tk · z*)가 남아 있다.
  - 홍련 스위트 `hr/` 는 고정 스탯 · 물리 타격에 맞춰 다시 보지 않았다.
- `tools/mboss_scarlet/api.py` 의 단계별 파일 소유 표(`_OWN_FILES` · `FILES_9_1`)는 개발 기록이다. 지운 경로(`items/` · `player/hr_moon` …)를 그대로 적고 있다.
- 사이드바 점수판 `stacks` 는 비어 있다. `mboss/cam/release` 가 되돌려 놓으므로 남겼다.
- 1절의 「생성기 계약 때문에 남은 것」(리그 `ev_*` 동작 · 배우 `coda` · 효과 킷 `ev_*` · `arrive_rift` 프리셋)은 부르는 곳이 없다. 리소스팩을 새로
  자를 때 리그 · 배우 · 킷 생성기에서 함께 빼면 된다(킷 그림의 자리 번호가 바뀌므로 리소스팩과 같이).
- 손으로 쓴 몇 파일의 주석이 아직 나루카미 · 커스텀 몹을 말한다(`player/def/judge` · `ghost_on` · `dodge_stamp` · `beat/hold_on` · `beat/clock` ·
  `death/av_place`). 코드 줄은 없다.
- 시험 봇 `tools/dev/prof/bot.py` 의 `swapf`(F 키)는 이제 패링을 누른다(26.3 의 player_action 7). 다만 공격에 맞춰 패링 · 닷지하는 봇
  스크립트는 아직 없어서, 실제 고정 스탯으로 끝까지 싸우는 균형 확인은 하지 않았다.
