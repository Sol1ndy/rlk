# 홍련 단독 전투 팩 (rlk · `scarlet/`)

`roguelike/` 를 복사해 **특수 보스 홍련(모듈 `boss/scarlet`, 경기장 `hr_field`) 한 판만** 남긴 데이터팩. 마인크래프트 26.3(포맷 121).
네임스페이스는 그대로 `rlk` 다(두 팩을 한 월드에 함께 넣지 않는다). 사용자가 정한 범위는 `roguelike/tools/dev/plan/split/hr_split.md`.
이 팩은 `roguelike/` 에 기대지 않는다(생성기 · 시험 도구 포함). `roguelike/` 는 이 팩 때문에 바뀌지 않는다.
새 월드에 넣으면 맵(야생 골짜기 + 경기장, `field/`: `tools/dev/plan/split/map.md`)을 짓고, 흐름(`flow/`, 11절)이 스폰 공터 →
튜토리얼 공터 Z1 ~ Z4 → 경기장 입구 → 홍련전 → 클리어 화면으로 이어 준다.
지금 판 · 묶기 · 새 월드에 넣는 법은 12절이다. 이 팩을 고치는 세션도 `roguelike/README.md` 0장(사용자 규칙 0-6, 시험 도구 0-8)을 따른다.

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
| `field/` | 맵: 골짜기 짓기(`build/*`) · 관문 닫기 · 열기(`gate/*`) · 하늘 고리(`sky/*`) · 맵 지점(저장소 `rlk:field map`) | `build_field.py`(맵 레인) |
| `flow/` | 게임 흐름: 접속 · 맵 짓기 대기 · 스폰 · 공터 Z0 ~ Z4 · 관문 · 경기장 입구 · 사망 · 클리어 · 시험 명령(5절 · 11절) | 손 |
| `snd/` `help/` `util/` `dev/` | 효과음 묶음 · 명령 도움말 · 도구 · 개발자 모드(`dev/toggle` · `dev/refill`) | 손 |

몸의 규칙(보스와 겹치지 않음)은 `mboss/`(생성) 와 `view/` 에, 공격 중 이동 규칙은 `player/swing/` 에 있다. 몹 상자(`tick.mcfunction` 의
세 줄 `x=-192,dx=1280,y=120,dy=400,z=-192,dz=960`: x −192 ~ 1088, y 120 ~ 520, z −192 ~ 768)는 골짜기(z 35 ~ 621)와 경기장(z −40 ~ 56)을
모두 덮는다. 손으로 쓴 다른 상자(경기장 쓸기 · 조준 · 투사체 되돌리기)는 작은 상대 상자라 그대로다.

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
  - 거절하는 경우: `'player'` 태그 플레이어가 없을 때, 전투 중일 때(`#mbOn mb 1`), 이미 기다리는 중일 때(`#spWait mb 1`), 맵을 짓는 중일 때
    (`#fieldBuilt field` 가 1 이 아님: 처음 짓기 · 다시 짓기 — 그동안 흐름이 플레이어를 대기 칸에 두므로, 전투의 이동과 서로 당기지 않게).
    이때 `#spOk mb 0` 이고 거절 이유를 채팅에 한 줄.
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

흐름 레인이 채웠다(무엇을 하는지는 11절). 훅은 넷이다. `flow/init` 은 `rlk:load` 가 `on_join` 줄 바로 앞에서 부르고, `flow/tick` 은
`rlk:tick` 이 몹 처리 바로 앞에서 부른다. `rlk:uninstall` 은 `flow/uninstall` 을 먼저 부른다.

| 훅 | 부르는 곳 | 실행자 | 하는 일(11절) |
|---|---|---|---|
| `rlk:flow/on_join` | `player/join/first`: 처음 접속했는데 이미 태그가 있음<br>`player/join/rejoin`: 다시 접속<br>`player/join/claim`: 태그를 받음(`reset_one` 뒤)<br>`rlk:load`: 리로드 때 태그 플레이어<br>네 곳 모두 홍련 전투 밖에서만(`#spOn` · `#mbLive` 가 1 이 아닐 때). 전투 중 재접속은 보스 쪽 멈춤 · 재개가 맡는다 | 플레이어, at @s | 맵이 없으면 대기 칸, 처음이면 스폰 공터(`flow/intro`), 다시 접속이면 F5 안내만. 리로드면 아무것도 |
| `rlk:flow/on_death` | `player/hook_respawn`: 사망 공간의 「돌아가기」(`death/finish` → `on_respawn`) 또는 바닐라 부활(`/kill` · 공허). 세계 규칙 `immediate_respawn` 이라 클라이언트는 죽자마자 되살아나 '죽어 있는' 틱이 없을 수 있다: `player/health_tick` 이 사망 횟수(`hpDth`, deathCount)가 오른 것을 보고 같은 길(`on_respawn`)로 보낸다. 진행 중인 전투는 그 전에 `mboss/cleanup` 으로 정리된다<br>`player/death/leave`: 사망 연출 중 밖에서 되살렸고 죽은 자리를 모름 | 플레이어 | 체력 가득. 홍련전이면 경기장 입구, 싸우던 공터면 그 공터의 입구(공터를 처음부터), 그 밖은 마지막 체크포인트 |
| `rlk:flow/on_clear` | `mboss/sp/won_kill`: 엔딩이 끝나고(검은 화면 아래에서 몸이 사라진 뒤), 처치 제목 다음 | 서버(플레이어는 `@a[tag=player,limit=1]`) | 단계 7, 걸린 시간, 80틱 뒤 클리어 화면 · 채팅 버튼. 아이템 · 버프 없음 |
| `rlk:flow/on_field_built` | `field/build/done`(맵 레인): 맵을 다 지음(처음 · 다시 짓기) | 서버 | 짓기가 건 경기장 상자 고정을 풀고, 세계 스폰 = 맵 스폰, 관문을 다시 맞추고, 대기 칸의 플레이어를 스폰 공터로 |

`on_death` 가 플레이어를 옮기지 않으면 `player/death/out` 이 플레이어를 돌려보낸다. 가는 곳은 죽은 자리이고, 모르면 경기장 시작 자리다.
흐름은 언제나 옮긴다(돌아갈 자리의 청크를 사망 연출 동안 미리 고정해 두므로 바로 옮겨진다: 11.6).
로비 · 런 실패는 없다. 그 자리는 모두 이 훅이다. 다시 하기는 클리어 화면의 버튼이다(11.1).

## 6. 생성기와 빌드 순서

데이터팩 쪽은 한 번에 돌린다: `bash tools/dev/regen_all.sh`. 아래 1~7 을 순서대로 돌리고, 끝에 `check_mboss_pack.py` 를 돌린다.

| # | 생성기 | 데이터팩 출력 | 리소스팩(`--resourcepack <RP>`) |
|---|---|---|---|
| 1 | `tools/build_mboss_core.py` | `mboss/**`(arena 제외) · `boss/test/*` | — |
| 2 | `tools/build_mboss_arena.py` | `mboss/arena/**` | — |
| 3 | `tools/build_field.py` | `field/**` · `structure/field/*.nbt` · 평지 오버월드(`data/minecraft/dimension/overworld.json`) · 경기장 하늘 타임라인(`timeline/arena_sky.json`) · 빈 `flow/on_field_built`(없을 때만) | — |
| 4 | `tools/build_mboss_hr_fx.py --skip-rp` | `boss/scarlet/fx/**` · `tools/mboss_hr_fx_manifest.json` | 홍련 효과 그림 · 글꼴 |
| 5 | `tools/build_mboss_scarlet.py` | `boss/scarlet/**`(rig · fx 제외) | — |
| 6 | `tools/build_balance.py` | `bal/**` | 글꼴 `rlk:bal` |
| 7 | `tools/build_combat_fx.py` | `player/def/fx/g/**` | 글꼴 `rlk:cb` |
| — | `node tools/build_scarlet_rig.mjs --datapack . --resourcepack <RP>` | `boss/scarlet/rig/**` · `tools/scarlet_rig_manifest.json` | 홍련 리그 모델 · 텍스처 |
| — | `node tools/build_player_rig.mjs --datapack . --resourcepack <RP>` | `char/motion/**` · `char/cine/**` | 아바타 · 무기 · 배우 모델 |
| — | `build_bossbar.py --resourcepack <RP>` | `bossui/**` | 보스바 글꼴 · 텍스처 |
| — | `build_fade.py` · `build_blank_tex.py` | — | 화면 페이드 · 투명 텍스처 |

생성기 입력:
- `tools/mboss_registry.json`: 보스 1 · 경기장 2
- `tools/field_terrain.py` · `tools/build_field.py`: 맵(골짜기 · 공터 · 관문 · 하늘 시계 · 맵 지점), 설계는 `tools/dev/plan/split/map.md`
- `tools/mboss_scarlet/*`: 홍련 모듈
- `tools/player_motion/**`: 리그 캐릭터는 없다. `locomotion.json` 의 `characters` 가 비어 있다. 아바타는 루미네 마네킹이고, 배우도 루미네 하나다.

`build_bossbar.py` 는 데이터팩 `bossui/**` 도 쓰지만 리소스팩이 있어야 돌아서 `regen_all.sh` 밖이다. `bossui/` 를 손으로 고치지 말고 이것을 돌린다.
리그 생성기(`build_player_rig.mjs`)는 `regen_all.sh` 밖이다. `tools/player_motion/**` 나 리그 생성기를 고쳤을 때만 돌린다(약 25초).
가지치기 뒤 이 생성기로 만든 리소스팩은 지금 리소스팩과 바이트가 같다. 새 리소스팩 zip 은 아직 만들지 않았다(10절).

## 7. 게이트 (팩 루트 `scarlet/` 에서)

1. `bash tools/dev/regen_all.sh` 가 `failures: 0` 을 낸다. 커밋 뒤 한 번 더 돌리면 `git status --short` 가 비어 있다.
2. `python3 tools/check_mboss_pack.py` 가 `0 problem(s)` 를 낸다.
3. `python3 tools/dev/sim/check_refs.py .` 에서 끊긴 호출이 0 이다. 남는 34줄은 모두 매크로가 만드는 id 의 앞부분이다(`function rlk:x/$(…)`):
   - `char/motion/{,clips/,events/,loco/}` · `char/cine/c/`
   - `mboss/hz/p/{c,r,b}/` · `mboss/pj/{b,h}/`
   - `boss/scarlet/fx/hud/l/` · `player/def/fx/g/t_`
   - `field/build/{s,fl}/`(맵 레인)
4. grep 검사: 지운 폴더로 가는 호출이 없다. `tick` · `load` 에서 닿는 원소 · 에너지 · 골드 · 경험치 · 아이템 보상 로직이 없다.
5. `RLK_DEV=/home/user/dev bash tools/dev/loadcheck.sh . <tag>` 가 `0 function load failure(s)` 를 낸다. 로그에 `Couldn't load tag` 가 없다.
   서버 준비는 `roguelike/README.md` 0-8 을 본다.
6. 실제 서버 + 머리 없는 플레이어 `Bot` 으로 돌린다(`tools/dev/prof/README.md`). 팩 복사본은 `bash tools/dev/prof/flow_copy.sh . <복사본> 2680`
   (흐름 표시 줄 + 최대 체력 10배: 봇은 클릭만 하고 패링 · 닷지를 하지 않는다). 새 월드든 지어진 월드든 된다: 두 스크립트 모두 먼저 맵이 다
   지어지기를 기다린다(`until … #fieldBuilt field 1`; 짓는 동안의 시험 시작은 거절된다). 두 스크립트를 쓴다:
   - `tools/dev/prof/s_scarlet.txt`: 접속 → 시험 시작 → CS0 건너뛰기 → 1500틱 전투 → `boss/test/kill` → 엔딩 → `flow/on_clear` → 다시 시작해
     바닐라 사망(`/kill`; 봇은 바로 부활)
   - `tools/dev/prof/s_scarlet_death.txt`: 전투 중 `player/die` → 사망 공간 → 「돌아가기」 → `/reload`

   통과: 로그에 오류 · `Failed` · 예외가 없고, 사망 뒤(「돌아가기」 · 바닐라 부활 · `/reload` 뒤 모두) `dthP 0`(새 월드의 바닐라 사망 뒤에는 값 없음) · `dead 0` ·
   `curHealth` = `maxHealth` · 아바타 하나(`execute if entity @e[tag=rlk_av]` → `Count: 1`) · 전투가 접힘(`#mbOn` · `#mbLive` · `#spOn` 0).
7. 흐름: 새 월드에서 봇으로 `tools/dev/prof/s_flow_a.txt` → `s_flow_b.txt` → `s_flow_c.txt` → `s_flow_d.txt`(팩 복사본은
   `tools/dev/prof/flow_copy.sh`, 체력은 그대로; 방법은 `tools/dev/prof/README.md`). 맵 짓기 대기(그동안 시험 시작 거절) → 스폰 →
   공터 1 ~ 4(관문 · 글 · 몹 · 추격 허스크의 예고 타격 · 패링 · 닷지 · 공터 사망) → 경기장 입장 → 홍련전 사망 → 다시 입장 → `boss/test/kill` →
   클리어 화면 → 두 버튼 → 시험 명령 · 다시 짓기 · `/reload` → 공터 · 홍련전의 바닐라 사망(`/kill`) → 공터 · 홍련전 중의 맵 다시 짓기
   (`rlk:field/build/start` 바로). 로그에 오류 · `Serialization errors` 가 없어야 한다.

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
- 지금 공터의 몹은 흐름의 자리 표시 몹(바닐라 허스크 · 대본대로 베는 수련 검객)이다(11.3). 이 규칙대로 피해 문맥을 채워 때린다.

## 9. 사용자 규칙 (`roguelike/README.md` 0-6 중 이 팩에 닿는 것, 모두 지킨다)

- 생성된 출력은 손으로 고치지 않는다(생성기 수정 → 재생성).
- 소리는 바닐라 소리만 쓴다.
- `scoreboard players add/remove` 에 음수 리터럴을 쓰지 않는다(26.3 은 그 함수 전체를 읽지 않는다).
- 리소스 id 는 소문자 `[a-z0-9_.-/]` 만 쓴다. 글꼴 비트맵 셀은 256 × 256 px 이하. 텍스트 컴포넌트마다 `font` 를 적는다.
- `summon` 은 execute 의 회전을 물려받지 않는다(방향은 소환 뒤 tp/facing 으로 준다).
- 팁 금지: 홍련전 화면 글자는 이름 · 단계 제목 · 패턴 이름 · 대사 · 숫자 · 실제 게임 문구 · 즉사기 경고 · 시스템 안내만.
- 텔레그래프 규칙, 바닥 아래로 내려가지 않기, 블록 속 텔레포트 금지, 디스플레이 NBT 는 자세를 주는 틱에 쓰기(0-6 원문).
  공터의 자리 표시 몹도 지킨다: 모든 타격은 19틱 전부터 조용한 예고(11.3; 추격 허스크도 바닐라 근접이 아니라 멈춰 서서 같은 박자로 벤다).
- 모델 이름 · ID 는 커밋 · 코드 · 문서 어디에도 쓰지 않는다. `wip/*` 가지는 push 하지 않는다.

## 10. 열린 항목

- 흐름(11절):
  - 공터의 몹은 자리 표시 몹이다(바닐라 허스크 · 대본대로 베는 수련 검객). 몹 생성기가 생기면 `flow/zone/k/*` 만 바꾼다. 추격 허스크는
    가까이 오면 멈춰 서서(AI 끔) 베므로, 여럿이 한 자리에 겹쳐 서고 같은 틱에 함께 벨 수 있다(바닐라 밀치기가 멈춘 몹에는 없다).
  - 혼자 하는 팩: 흐름 · 하늘 고리는 `player` 태그 한 명만 본다. 진행은 월드에 하나라, 새 플레이어가 태그를 받아도 이어진다.
  - 난이도가 평화로움이면 흐름이 보통으로 바꾼다(허스크가 사라지지 않게). 쉬움 · 보통 · 어려움은 그대로 둔다.
  - 달리기는 막지 않았다(`map.md` 의 걷는 시간은 걷기 기준).
  - P2 의 진홍 · 검정 하늘과 안내 글의 모양(제목 · 액션바 · 채팅 버튼)은 클라이언트로 보지 못했다(봇은 화면이 없다).
  - 흐름 밖에서 먼 곳으로 `/tp` 하면 시점 시스템이 아바타를 새로 만든다(11.6: 흐름의 이동은 `flow/go` 로 피한다). 옛 마네킹은 읽히지 않은
    청크에 남지만, 그 청크가 다시 읽히는 틱에 `view/tick` 맨 앞이 지운다(번호 `avId` 가 지금 것과 다름; 아바타는 늘 하나).
- 새 전투 요소가 없다. 핫바 1~8번은 비어 있다. A6 훅 `#a6q` 과 퍼펙트 패링 보상 훅 `player/def/hook/pp_reward` 는 아무것도 하지 않는다.
  요소가 정해지면 `hrfair`(`tools/dev/sim/hr/review/bal/`)로 체력 · 피해를 다시 맞춘다.
- 몹 생성기가 없다(8절). 튜토리얼 몹은 지금 흐름의 자리 표시 몹이다(11.3).
- 아바타는 루미네 마네킹이다(스킨 디스플레이 리그가 아님). 사용자 스킨은 아직 없다.
- 리소스팩: 이 팩이 쓰는 몫만 잘라 낸 새 zip 은 아직 없다. `roguelike/` 의 12-13c(`rlk_hud_resourcepack_1213c.zip`)를 그대로 쓴다
  (12-22: 이 팩이 부르는 아이템 모델 · 글꼴이 모두 그 안에 있음을 확인).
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
  스크립트는 아직 없어서, 실제 고정 스탯으로 끝까지 싸우는 균형 확인은 하지 않았다(공터의 수련 검객에는 `flow_copy.sh` 의 도우미가
  신호에 맞춰 F · 우클릭을 누른다: 7절 7). 봇은 바닐라 사망에 바로 부활을 보낸다(`immediate_respawn` 의 클라이언트처럼).

## 11. 흐름 (`flow/`, 손)

### 11.1 한 판

1. 로드(`flow/init`, 멱등): 목표 `fl` · `flTk` · `flGn` · 트리거 `flRetry`, 안내 글 표(`flow/text`), 맵(`field/init`), 세계 규칙.
   맵이 없으면(처음 · 실패) 맵 짓기를 시작한다.
   - 세계 규칙(26.3 이름, 서버에서 확인): `fire_spread_radius_around_player 0` · `mob_griefing false` · `mob_drops false` ·
     `immediate_respawn true` · `respawn_radius 0` · `keep_inventory true`. 시간 · 날씨 · 자연 스폰은 맵 레인의 `field/init` 이 끈다.
     바로 부활하는 바닐라 사망(`/kill` · 공허)도 사망으로 잡는다(5절 `on_death`: `player/health_tick` 의 사망 횟수).
   - 난이도가 평화로움이면 보통으로(자리 표시 몹이 허스크라 평화로움에서는 바로 사라진다).
2. 접속(`on_join`): 맵을 짓는 동안에는 스폰 위 하늘의 배리어 칸(899..903 × 259..264 × 600..604)에서 기다린다(`flow/hold/*`: 체력 가득,
   액션바 「맵을 준비하는 중 골짜기 n%」 → 「경기장」). 다 지어지면(`on_field_built`) 칸을 걷고 스폰 공터로. 짓는 동안에는 홍련전이 없다:
   엔진이 시작을 거절하고(4절), 대기를 시작할 때(`flow/hold/start`) 돌고 있던 전투는 접는다.
   - 이미 지어진 맵을 누가 `rlk:field/build/start` 로 바로 다시 짓기 시작하면, 다음 틱에 흐름이 알아채(`flow/rebuild_seen`: 맵이 지어지지 않았는데
     플레이어가 자리에 서 있음) 시험 `flow/test/rebuild` 와 같이 정리한다: 홍련전 · 공터를 접고 자리 표시 몹을 허수아비까지 모두 지우고
     (읽히지 않은 청크의 것은 다시 읽히는 틱에) 대기 칸으로.
     다 지어지면 처음처럼 스폰 공터(진행도 처음부터).
3. 스폰 공터 Z0(`flow/intro`): 진행을 처음으로, 루미네(`player/reset_one`), 서바이벌이면 모험 모드, 맵 스폰(901.5 201 602.5, 골짜기 쪽)에
   세우고 부활 자리도 거기로. 원래 팩의 F5 안내(채팅)와 Z0 안내 글. 5칸 앞에 쓰러지지 않는 허수아비 하나.
4. 공터 Z1 ~ Z4: 몸이 공터 원(맵 `zones[n]` 의 중심 · 반지름) 안에 들어서고 그 공터의 청크가 다 읽혀 있으면 싸움이 시작된다(`flow/zone/start`):
   앞 관문 n · 뒤 관문 n − 1 을 닫고, 체크포인트 = 그 공터의 입구, 자리 표시 몹, 안내 글. 0.5초마다 몹을 세어 두 번 잇달아 없으면 공터를 깬다
   (`flow/zone/clear`): 관문을 열고 「길이 열렸다」, 체력 가득(이 팩의 유일한 회복), 다음 단계. 멀리 밀려난 추격 몹은 1초마다 공터 가운데로 되돌린다.
5. Z4 를 깨면 경기장 틈(맵 `arena.gap`)이 열리고 체크포인트 = 경기장 입구(맵 `arena.respawn` 880.5 201 42.5). 접근로 Z5 는 걷기만 한다.
6. 경기장 입장(`flow/arena/enter`): 몸이 틈을 지나 경기장 안(x 878 ~ 884, z < 33)에 들어서면 단계 6, 시도 +1, 체력 가득, 경기장 시작 자리로 옮기고
   틈을 닫은 뒤(뒤를 막음) `mboss/sp/start {id:"scarlet"}` — 경기장 확인 뒤 CS0(점프 길게 = 건너뛰기). 싸우는 동안은 다시 시작되지 않는다.
   엔진이 전투 없이 끝나면(취소 · `rlk:reset` 등; `flow/arena/watch` 가 20틱 본다) 입구로 되돌린다.
7. 사망(`on_death`): 언제나 체력 가득.
   - 홍련전: 경기장 입구로(단계 5, 틈 열림, 경기장 겉모습이 진홍 · 검정이면 달로 되돌림). 다시 걸어 들어가면 CS0 부터 다시.
   - 싸우던 공터: 그 공터의 입구로. 남은 몹은 지우고 관문은 닫힌 채 — 입구가 공터 원 안이라 곧 다시 시작한다(몹 · 글).
   - 그 밖: 체크포인트.
8. 클리어(`on_clear`): 단계 7. 처치 제목(「홍련 도전 성공」 72틱)이 끝난 뒤 큰 제목 「CLEAR」 + 아랫줄 「홍련 격파 m:ss」(홍련전 시간),
   채팅에 홍련전 · 골짜기부터 걸린 시간과 시도 횟수, 버튼 [다시 도전](경기장 입구로) · [처음부터](스폰 공터로) — 트리거 `flRetry` 1 · 2.
   플레이어는 경기장에 그대로 있고 틈은 열려 있다. 아이템 · 버프는 주지 않는다.

### 11.2 공터 (지금 맵의 값; 흐름은 생성된 저장소 `rlk:field map` 에서 읽는다)

| 공터 | 중심 (x, z) · 반지름 | 입구 = 체크포인트 | 자리 표시 몹 | 안내 글(`flow/text`) | 닫는 관문 |
|---|---|---|---|---|---|
| Z0 스폰 | (902, 606) · 15.5 | 스폰 901.5 201 602.5 | 허수아비 1(AI 없음, 체력 200, 1초마다 채움) | 이동 · 시점(F5) · 좌클릭 공격 | — |
| Z1 | (882.4, 514.3) · 18.5 | 885.1 201 530.9 | 추격 허스크 5(체력 60) | 콤보(1타 → 2타) | 1 |
| Z2 | (840.5, 403.6) · 17.5 | 840.6 201 419.6 | 수련 검객 3(철 검, 체력 120): 패링 됨 | 패링(F): 흰 · 금빛 반짝임 = 맞기 7틱 전 | 1 · 2 |
| Z3 | (914, 304) · 17.5 | 909.3 201 319.2 | 수련 검객 3(도끼, 체력 120): 패링 불가 | 퍼펙트 닷지(우클릭): 노란 섬광 = 막을 수 없음 | 2 · 3 |
| Z4 | (859, 191.9) · 22.5 | 864.9 201 212.0 | 우두머리 1(정예: 균형치 7칸 · 그로기 80틱, 체력 320) + 추격 허스크 2 | 균형치 · 그로기 | 3 · 4 |
| 경기장 | 입구선 x 878 ~ 884, z 33 | 입구 880.5 201 42.5 | 홍련 | 없음(팁 금지) | 틈 |

관문 n 은 공터 n 의 출구 쪽에 있다(맵 `gates[]`: 1 오크 · 2 바위 · 3 가문비 · 4 대나무). 닫기는 그 칸에 생물이 서 있으면 아무것도 놓지 않고(맵 레인의 `close`) 다음 틱에 다시 한다.

### 11.3 자리 표시 몹 (`flow/zone/*`, `flow/tr/*`)

- 모두 바닐라 허스크다(낮에도 타지 않음): 태그 `rlk_fl_placeholder` · `rlk_fl_z<n>`, 떨굼 · 증원 없음. 다음 틱에 몹 공통층(`mob/setup`)이 팩의
  몹으로 만든다(체력 `mhp0` · 체력바 · 균형치 · 아바타를 노림). 몹 생성기가 생기면 `flow/zone/k/*`(종류마다 함수 하나)만 바꾼다.
- 추격 허스크(`flow/tr/ch`): 바닐라 AI 로 몸(아바타)을 쫓는다(약 2.3 블록/초). 몸이 2.6칸 안이고 땅에 서 있으면 멈춰 서서(AI 끔, 표식
  `rlk_fl_hold`; 바닐라 근접이 닿는 약 2칸 안에 들기 전) 아래 수련 검객과 같은 타격 시계로 벤다(예고 · 패링 신호 · 휘두르기 · 타격; 원피해 20 →
  방어 뒤 16, 패링 됨). 타격 뒤 쉼 30틱. 몸이 3칸 넘게 멀어지면(타격 중이 아닐 때) 다시 쫓는다. 바닐라 공격력은 0 이라 멈추기 전에 바닐라
  근접이 닿아도 피해는 없다. 그로기 동안의 AI 는 균형치(`bal/fam/noai_*`)가 맡는다.
- 수련 검객(AI 없음, 제자리): 몸이 3.5칸 안이면 20틱에 걸쳐 한 번 벤다.
  - 1 · 5 · 9틱 조용한 예고(갑옷 소리 · 칼 둘레 빛; 텔레그래프 12틱 이상)
  - 8틱 노란 섬광(패링 불가 검객, 맞기 12틱 전: 전투의 패링 불가 경고) · 13틱 흰 · 금빛 패링 신호(패링 되는 검객, 맞기 7틱 전: 홍련의 신호)
  - 17틱 휘두르기, 20틱 타격(몸이 4칸 안; 닷지 창이 열렸으면 7칸 안) → 쉼 30틱(우두머리 24틱)
  - 타격은 팩의 피해 길(`player/hit_in`: 근접, 등급 0 · 우두머리 1, 패링 불가 `#hcNP 1`)이라 패링 · 닷지 · 방어가 그대로 판정된다.
    원피해 30 · 40(패링 불가) · 45(우두머리) → 방어 뒤 24 · 32 · 36. 퍼펙트 패링은 그 검객의 균형치를 한 칸 깎는다(4번이면 그로기).
  - 박자 멈춤(`#btHold cb`) · 그로기 동안은 쉰다.
- 세대(`#flGen fl`, 몹의 `flGn`): 사망 · 다시 시작 · 시험 때 세대를 올리고 지운다. 읽히지 않은 청크에 남았던 옛 세대 몹은 다시 읽힐 때 지운다.

### 11.4 안내 글 · 하늘

- 글 표는 한 곳이다: `flow/text`(저장소 `rlk:flow txt.<키>` = {t 큰 제목, s 아랫줄, c 채팅}). 키 이름은 keybind 컴포넌트라 플레이어가 바꾼
  키가 그대로 보인다. 글은 기다렸다가(저장소 `rlk:flow pk`) 플레이어의 큰 제목(`vBig`)이 비면 띄운다(사망 연출 · 처치 제목 위에 덮지 않음).
- 홍련전(단계 6) 안에서는 흐름이 아무것도 띄우지 않는다(팁 금지).
- 하늘: 맵 레인의 하늘 고리(`field/sky/tick`)가 플레이어가 선 곳으로 오버월드 시계를 정한다(스폰 100500 · Z1 102000 · 경기장 114000 = 그믐
  자정; 192000 으로 나눈 나머지가 96000 ~ 119999 이면 그믐). 흐름은 `/time` 을 쓰지 않는다. 끄기: `scoreboard players set #fieldSky field 0`.

### 11.5 점수 · 저장소 (목표 `fl`)

| 이름 | 뜻 |
|---|---|
| `#flSt` | 단계: 0 자리에 서기 전 · 1 ~ 4 다음 공터(Z1 ~ Z4) · 5 경기장 입구 열림 · 6 홍련전 · 7 격파 |
| `#flZs` | 지금 공터: 0 기다림 · 1 싸움 |
| `#flPl` · `#flHold` | 자리에 섬 · 맵 짓기 대기 |
| `#flG1` ~ `#flG5` | 관문 1 ~ 4 · 경기장 틈(5)을 닫아 둠 1 / 열어 둠 0. `flow/gate/set {n,v}` 로 바꾸면 `flow/gate/tick` 이 맞춘다(청크가 없으면 그 청크를 고정하고 기다림, 1초마다 다시 씀) |
| `#flTry` · `#flT0` · `#flJ0` | 홍련전 시도 횟수 · 홍련전 시작 시각 · 골짜기 시작 시각 |
| `rlk:flow cp` · `zc` | 체크포인트(부활 자리 · 사망 뒤 갈 곳) · 지금 공터 |

### 11.6 먼 이동 (`flow/go`)

- 흐름의 순간이동은 `flow/go` 다: 목적지 청크가 읽혀 있으면 바로, 아니면 그 청크를 잠깐 고정하고 읽힌 뒤 옮긴다. 안 읽힌 청크로 바로 옮기면
  아바타가 선택자에 보이지 않는 칸에 들어가, 시점 시스템이 아바타를 새로 만들고(`view/spawn`) 옛 마네킹이 쓰러지는 모습이 보였다
  (서버 기록 `Serialization errors … Invalid pose: dying`).
- 사망 연출 동안에는 돌아갈 자리(체크포인트)의 청크를 미리 고정한다. 그래서 `on_death` 의 이동은 바로 된다. 고정은 60틱 뒤에 푼다.
  경기장 단계에서 엔진의 경기장 작업이 그 상자를 쓰는 동안에는 기다렸다가 푼다.

### 11.7 시험 명령

| 명령 | 하는 일 |
|---|---|
| `/function rlk:flow/test/zone {n:2}` | 공터 n(1 ~ 4)의 입구로. 앞 공터는 깬 것으로 한다(관문 1 ~ 4 열고 틈은 닫음). 곧 그 공터의 싸움이 시작된다 |
| `/function rlk:flow/test/arena` | 공터를 다 깬 것으로 하고 경기장 입구로. 틈으로 걸어 들어가면 홍련전 |
| `/function rlk:flow/test/boss` | 흐름의 길로 홍련전을 바로 시작한다(입구를 넘은 것과 같음) |
| `/function rlk:flow/test/reset` | 처음부터: 진행 · 공터 · 관문을 처음으로, 스폰 공터로(클리어 화면의 [처음부터]와 같음) |
| `/function rlk:flow/test/rebuild` | 맵을 처음부터 다시 짓는다(약 30 ~ 45초). 그동안 대기 칸, 다 지어지면 스폰 공터. `rlk:field/build/start` 를 바로 불러도 같다(11.1 의 2) |
| `/kill @e[tag=rlk_fl_z2]` | 공터 2 의 몹을 모두 쓰러뜨린다. 곧 관문이 열린다 |
| `/function rlk:boss/test/kill` | 홍련 처치: 엔딩 → 클리어 화면 |
| `/trigger flRetry set 1` · `2` | 클리어 화면의 [다시 도전] · [처음부터] |
| `/scoreboard players get #flSt fl` | 지금 단계 |

시험 명령은 진행 중인 홍련전을 먼저 접는다(보상 · 훅 없음). `zone` · `arena` · `boss` · `reset` 은 맵이 지어지고 자리에 선 뒤에만 된다.

## 12. 묶기 · 설치 · 판 기록

### 12.1 묶기

`tools/` 는 넣지 않는다. `zip` 은 있는 파일에 덧붙이므로 먼저 지운다.

```bash
OUT=<내보낼 폴더의 절대 경로>; mkdir -p $OUT
cd /home/user/rlk/scarlet && rm -f $OUT/scarlet.zip && zip -qr $OUT/scarlet.zip pack.mcmeta README.md data && unzip -tq $OUT/scarlet.zip
```

판마다 `load.mcfunction` 의 도장 줄(「시스템 로드 완료 · 빌드 MM-DD …」)과 `pack.mcmeta` 설명 끝의 날짜를 같이 고치고, 7절 게이트를 돌린 뒤
아래 판 기록에 한 줄을 더한다.

### 12.2 새 월드에 넣는 법

이 팩은 오버월드를 평지로 바꾸므로(`data/minecraft/dimension/overworld.json`) **월드를 만들 때** 넣어야 한다. 이미 있는 월드에 넣으면 지형이 섞인다.

1. 새 월드 만들기 → 「데이터 팩」 → `scarlet.zip` 을 창에 끌어다 놓고 선택됨 쪽으로 옮긴다. `roguelike` 데이터팩은 함께 넣지 않는다.
2. 월드를 만든다. 「실험적 설정」 경고가 나오면 계속한다(차원 설정을 바꾸는 팩이면 뜨는 바닐라 안내).
3. 리소스팩 12-13c 를 켠다.
4. 첫 접속 때 맵을 짓는다(약 30 ~ 45초, 대기 칸). 시험 명령(11.7)을 쓰려면 치트를 켜고 만든다.

### 12.3 판 기록 (최신이 위)

- **12-22b** 첫 접속 걷기 고침: 새 월드에서 맵이 지어질 때까지 이동 키를 누르지 않으면 걷지 못하던 것(다시 접속하기 전까지; [처음부터] 뒤에도 같음).
  원인은 먼 순간이동이 이동 방향 표식 `rlk_vmk` 를 옛 자리에 두고 가 그 청크와 함께 내려간 것. `view/sync` 가 표식도 옮기고, 없으면 `view/tick` 이 새로 만든다.
- **12-22** 첫 판: `roguelike/` 12-13d 에서 홍련만 남김(1절), 야생 골짜기 맵 + 돔 없는 `hr_field`(`tools/dev/plan/split/map.md`), 흐름(11절),
  고정 스탯(3절). 공터를 깰 때와 홍련전에 들어설 때 체력 가득. 리소스팩 12-13c 그대로.
