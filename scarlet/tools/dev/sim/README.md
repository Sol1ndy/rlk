# 시험 도구 (`tools/dev/sim/`)

게임을 띄우지 않고 돌리는 **mcfunction 모의기와 시험 스위트 · 정적 검사기 · 오프라인 그림 도구**, 그리고 홍련을 만들 때 쓴 **계획 · 계약 · 브리프 · 검토
문서**(`hr/PLAN.md` · `hr/contract.md` · `hr/stage_briefs.md` · `hr/requests/` · `hr/review/` · `hr/i1/`)다. 데이터팩 zip 에는 들어가지 않는다.
다른 보스 · 캐릭터 · 몹의 스위트와 문서는 이 꾸러미에 없다. `roguelike/tools/dev/sim/` 에 있다. 스위트의 주석과 `hr/` 의 문서가 드는 `ar/…` · `az/…` · `mb2/…` · `tk/…`
경로는 그쪽의 것이다(이 꾸러미에는 여기의 도구가 쓰는 `az/understand/rigtech_render.py` 와 `rd/tests/sound_ids.txt` 만 남겼다).

- 필요한 것: Python 3.13(표준 라이브러리만; 그림은 numpy · Pillow), Node 22(`hr/cine/*.mjs`).
- 스위트는 데이터팩을 **읽기만** 한다. `PYTHONDONTWRITEBYTECODE=1` 을 주면 `__pycache__` 도 남지 않는다. 출력(`out/` `tmp/` 그림)은 `.gitignore` 가 막는다.

## 1. 실행 전에

- `sk/`(3-3)의 스위트와 정적 검사기(3-1)는 이 꾸러미의 자리에서 바로 돌린다. 홍련 스위트(3-2) 가운데 `test_kit` · `test_cine` · `test_blade` · `test_clips_h1c` · `test_contact` 도
  이 꾸러미만으로 돈다: `cd tools/dev/sim/hr/tests && python3 test_kit.py <이 꾸러미의 절대 경로>`.
- 나머지 홍련 스위트는 챕터 보스 틀의 방 · 상태 파일까지 읽으므로 `roguelike/` 가 있어야 한다. 데이터팩 밖에 `roguelike/` 를 복사하고, 이 꾸러미의 `boss/scarlet` 과 그것이 부르는 폴더(대사 · 화면 효과 ·
  달 · 억새 · 전투의 빛 카드 · 퍼펙트 패링과 닷지의 박자 · 컷신 카메라), `tools` 를 그 위에 넣은 폴더에서 돌린다.

  ```bash
  cp -a /home/user/rlk/roguelike <작업>/roguelike && R=<작업>/roguelike F=data/rlk/function
  for x in boss/scarlet view/talk view/post view/moon view/skip field/reeds field/cards player/def/fx player/def/beat player/def/{pd,loose}.mcfunction mboss/cam char/cine/c player/dash{,_move_tick}.mcfunction view/new.mcfunction; do
    rm -rf $R/$F/$x; mkdir -p $R/$F/$(dirname $x); cp -a $F/$x $R/$F/$x; done
  cp -a $F/player/dodge/. $R/$F/player/dodge/      # 지우지 않고 덮는다: 그쪽 마네킹 캐릭터의 crouch · stand 를 test_wi 가 부른다
  sed -i 's#^scoreboard players \(remove @s dashMoveT 1\|set @s dashMoveT 0\)$#&\nexecute if score @s dashMoveT matches 0 if score \#dgCr cb matches 1 run function rlk:player/dodge/stand#' $R/$F/player/{dash_move_tick,dodge/cut}.mcfunction
  echo '# (이 꾸러미의 아바타 리그는 그쪽에 없다)' > $R/$F/char/motion/stand.mcfunction
  sed -i 's/intro:1450,death:1494/intro:1940,death:1454/' $R/$F/mboss/register.mcfunction      # 등장과 엔딩의 길이(tools/mboss_registry.json): 그쪽 등록은 옛 길이에서 끊는다
  sed -i 's#^scoreboard players set \#mbP mb 0$#execute as @a[tag=player,tag=rlk_mb_camh,limit=1] unless score @s dead matches 1 run function rlk:mboss/cam/av\n&#' $R/$F/mboss/world.mcfunction
  cp -a tools/. $R/tools/
  cd $R/tools/dev/sim/hr/tests && python3 pat_p1.py $R
  ```

  이때 도는 엔진(`mboss/cam` 밖의 `mboss/**` · `combat/**`)은 `roguelike/` 의 것이다. 이 꾸러미의 엔진으로 싸움을 보는 것은 `sk/full.py` 와 실서버다.
- 옛 스크래치패드 경로가 박힌 코드는 둘이다: `hr/tests/test_rig.py` 의 기본값(`--dp` / `--rp` 로 준다)과 `az/understand/rigtech_render.py` 의 `S`(`preview/raiden_preview.py` 를 거기서 읽는다).
  뒤의 것을 쓰는 그림 도구(`hr/cine/{shots,built_shots}.py`)는 `tools/dev/sim` 의 사본에서 그 줄을 사본의 경로로 바꾸고 돌린다.

## 2. 모의기 라이브러리

의존 순서: `mcsim` ← `fgsim` ← `azsim` ← `cmsim` ← `hrsim`(모두 `hr/tests/lib/`). `hr/s1k/lib/` 의 넷은 효과 도구 · 경기장 스위트가 쓰는 사본이다. 앞의 넷은
`roguelike/tools/dev/sim/` 의 것을 그대로 복사한 것이라 고치지 않는다(더할 것은 `hrsim.py` 에). 그래서 이 꾸러미에 없는 방 · 원소 · 다른 보스의 줄이 그 안에 남아 있다.

| 파일 | 무엇을 흉내 내나 |
|---|---|
| `mcsim.py` | 작은 mcfunction 해석기: scoreboard · execute(as/at/positioned/rotated/facing/if/unless/store) · return · function(매크로, with storage) · summon · kill · tag · tp · data get/modify, 매크로 줄. 모르는 명령(particle, playsound, title …)은 세고 무시. 알려진 차이: 정수 `summon` / `tp` 좌표의 +0.5 보정 없음 |
| `fgsim.py` | 보스 틀 세계: `F:mboss` 바깥 엔진 함수는 대역, `combat/apply` · `incoming` 은 진짜. 속성 수정자, Motion |
| `azsim.py` | 엔진 래퍼: `combat/apply` · `apply_mods` · 처치 경로 · `player/take_damage` 등을 **데이터팩에서 그대로** 돌림. 엔진 난수는 보스 AI 난수와 분리. 데이터팩은 `AZDP` 환경변수 또는 인자 |
| `cmsim.py` | 블록 세계(fill / setblock / `if block`), 청크 불림(forceload + 지연), tellraw · title · stopsound 기록, 따옴표 NBT 키 |
| `hrsim.py` | 홍련의 모듈 세계(`H1Sim` · `ScSim`; 아래 3-2 끝과 `hr/tests/lib/README.md`) |
| `hr/s1k/lib/hrfxsim.py` | 효과 도구 모의기: 서버 틱 순서, item_display 소환 SNBT, 단계 병합, bossbar · title, `execute summon`, NBT 목록 필터 |
| `hr/h2/{camsim,seqsim}.py` | 시퀀스의 세계: F5 시점 · 카메라 잠금 · 배우의 대역 |
| `cb/tests/lib/psim.py` | 플레이어 쪽(입력 · 판정 · 닷지 · 패링) 모의기. 같은 폴더의 `mcsim.py` 를 읽는다 |
| `sk/{own,full}.py` | 이 꾸러미의 엔진과 플레이어를 `rlk:tick` 의 순서로 함께 돌린다(3-3) |

## 3. 스위트

### 3-1. 정적 검사기
| 파일 | 실행 | 무엇 |
|---|---|---|
| `check_refs.py` | `python3 check_refs.py <dp>` | 부르는 함수 · 함수 태그가 있는지, `$(` 가 매크로 줄 밖에 없는지 |
| `check_macro.py` | 데이터팩 루트에서 `python3 <sim>/check_macro.py <dp>` | `$` 줄의 `$(키)`, 매크로 함수 호출의 인자(빠진 키 · 인자 없이 호출 · 매크로가 아닌데 인자), 없는 함수 |
| `check_nbtpath.py` | `python3 check_nbtpath.py <dp>/data` | NBT 경로 인자가 게임 문법(NbtPathArgument)에 맞는지 |
| `mb/lint_mc.py` | `python3 mb/lint_mc.py <dp> [data/rlk/function 아래 경로 …]`(경로를 안 주면 `mboss/` 만 본다; 전체는 `boss char combat …` 처럼 폴더를 준다) | 명령 모양 린터(괄호 · 따옴표 · execute 문법 · 선택자 · 좌표 · 명령별 모양, 매크로) |
알려진 오탐이 많으므로 **고치기 전 트리의 결과와 비교해 새로 생긴 것만** 본다.

### 3-2. 홍련 (`hr/tests/`)
`<dp>` = 시험할 데이터팩(1절의 폴더), `<rp>` = 풀어 둔 리소스팩. 폴더: `hr/tests/lib` = `hrsim.py` 와 모의기 사본, `hr/s1k/lib` = 효과 도구 · 경기장 모의기,
`hr/s1k/vanilla/` = 경기장 시험이 읽는 26.3 바닐라 블록 태그 몇 개. 문서 안의 `HR/…` 는 `hr/…` 다.

- 이 꾸러미만으로: `test_kit` · `test_cine` · `test_blade` · `test_clips_h1c` · `test_contact` · `test_actor` 의 `clips`(컷신 배우의 동작 표, 싸움의 컷신 다섯, 90가지: `python3 test_actor.py <dp> clips`).
  `test_actor` 의 나머지 절은 옛 게임의 캐릭터들을 보는 것이라 여기서는 돌지 않는다. 이 꾸러미의 스킨 셋으로 선 배우는 `sk/test_room.py` 가 본다.
- `roguelike/` 사본에서(1절): `pat_p1` · `pat_p2` · `pat_ghost` · `test_gauge` · `test_step` · `test_cam` · `test_skill_target` · `test_bal_hr` · `test_input_hr` · `test_metro` · `test_wi` ·
  `test_scarlet` · `test_flow` · `test_seq`. `test_seq` 는 길어서 부분마다 돌릴 수 있다: `python3 test_seq.py $R static|run|stages|skip|life|lost|actor|frames`, 장면 하나만은 `run:intro` · `stages:cs1`(자리까지 고르면 `stages:cs1:ne`) · `skip:ending`처럼. 남아 있는 실패는 넷이다: `static` 의 F3 I18(등장의 1758 ~ 1802틱에
  챙 밑으로 눈의 아랫줄이 반 픽셀쯤 나온다는 계산. 필름에서 눈동자는 챙에 가려져 있다)과 `run` 의 F5(시야각 70에서 머리 하나가 화면 가장자리에 걸리는 틱이 있다: `cs1` · `repel` · 엔딩. 90에서는 `cs1` 9틱 · `repel` 52틱뿐이다).
  `frames` 는 장면을 무대 다섯에서 그리므로 가장 길다. 가운데 무대만 그려 돌린 결과는 F1 ~ F4 통과다.
  일부만 통과하는 것(12-23d): `test_vi`(208가지 가운데 207) · `test_body`(329가지 가운데 284: 연참 · `tri` · `nb` 에서 두 몸이 1.4칸보다 가까워지는 틱이 있다).
- 이벤트 · 보상 · 방을 떼어 낸 뒤로 끝까지 돌지 않는 것: `ev_dry`(보상 훅을 읽음), `test_arena_hr`(방의 파일을 읽음; 그 앞의 91가지는 이
  꾸러미에서 통과한다).

| 파일 | 실행 | 무엇 |
|---|---|---|
| `test_rig.py` | `--dp <dp> --rp <rp> [--rebuild]` | 리그 계약(29부위 · 58클립 · 호출 · 앵커) · 소환 · 모델(유령 쌍둥이 · 갓 테) · `item_sword` · 모든 클립의 키(바닥 · 120도 · 컬링 · 소품 방향) · mcsim 실행 · 색 거리 · 영상 클립의 이벤트 상태 52곳 · 넘겨 주는 자세; S2c · S2d(I2, 매니페스트에 S2d 항목이 있을 때): 스킨 · 몸(아바타 모델과 같은 상자 · UV, 슬림 팔) · 뼈대 · 계약 값 = 빌드가 잰 값 · 접촉 · 공중 · 칼날 매 틱 · 든 소품 · 갓 · 섞여 들어오기 · 등장의 바위 · 각도 보존(`scarlet_retarget.mjs --dump`) · 리타깃 표 · 결합; `--rebuild` 는 리그 생성기를 두 번 실제로 돌려 바이트 비교(I2: 152); F-I: 아이템 정의의 `display_context` 고르기와 슬롯 아이콘 `item_sword_icon`(GUI × 2 에서 양 끝 모서리 줄 말고 줄마다 2 px 이상 · 100 px 이상 · 한 덩어리, 슬롯 안, 긴 부분 2 GUI px 이상, 바닥 변환), 코등이 카드 자리(HR-03), CS3(5 %) → CS4 이음매(몸은 맞물리고 머리 ≤ 0.25칸, 갓은 0틱 하드 컷 밑에서만, HR-31) |
| `ev_dry.py` | `--dp <dp> [-v]` | 시퀀스 8개의 가짜 Writer 빌드(효과 도구 켜고 / 끄고, 두 번 같음) · 참조 · 정적 규칙 · 틱 · 대사 · 음악 · 모습 · 경고 띠 · 신호 · mcsim 시운전(이벤트 두 갈래, 매 틱 `cancel`, CS4 거리); F-I: CS4 0틱의 하드 컷(`seq.SEAM_CUT`, HR-31) |
| `test_scarlet.py` | `<dp> [절 …]` | 코어: 훅(앉는 돌 자리는 명령마다 소수점까지 그대로: `hooks` K3b — 게임은 소수점 없는 x · z 를 블록 가운데로 옮기고 모의기는 쓴 그대로 읽음) · 단계 순서 · 바닥 · 무적 · 실드 · 판정 · 쓰러짐 · lead-in · 건너뛰기(시험 35 · 36 · 44 와 점프 키: 장면의 마지막 부분(`api.SKIP_TO`)으로 가고 그 뒤는 다 본 것과 같다; 반격 장면 둘은 키를 받지 않는다; 상태의 비교는 `test_seq` 의 `skip`) · AI · 멈춤 / `/reload`(시계 `#sq -1`) · 정리 · 배경 효과의 박자(`phases` P14 · P15: P1 10틱 · P2 쪽 6틱, 장면 중 없음) · 모습 작업마다 장식 소품(`look` L5) · CS4 거리(`cs4`) · 틱 비용(`cost`: 효과 도구도 진짜로 돌려(`kit_on`) 단계별 평균 · 최대 · 효과 도구 몫, 조각 틱 따로); F-I: `cleanup` C3(이긴 · 멈춘 · 정리 뒤 목표 hr 에는 이벤트 점수만, 저장소 `seq` 없음 — F3 요청 r5); V2(HR-50): `cost` 가 쓰러짐(타이머 · 5 % 바닥 → lead_down), A8 · A13 실패 갈래(되살아남 → lead_stand → A13), 멈춤 · `/reload`(A8 판정 직후 · P2 · 쓰러짐)까지 재고(Z5: 모두 닿음), Z4(HR-51: 이미 그 모습인 경기장에 모습 작업 없음) · Z6(HR-52: CS0 동안 킷의 틱마다 소품 사슬이 안 돎); `look` L6(HR-51: 도장이 요청한 모습이면 작업 없이 장식만) |
| `pat_p1.py` · `pat_ghost.py` | `<dp> [key …]` | 1 · 2페이즈 패턴과 연참: 타격 틱 = 클립 이벤트, 모양 · 등급 · 넉백, 예고 ≥ 12 / 20틱, 겨눔 고정, 끝점(`mv/ok`), 유령 창, 원반(틱당 1.75칸), 베기 9번 · 대시 에이전트 · 실드 · 판정 · 스위치, 매 틱 취소 |
| `test_skill_target.py` | `<dp> <scarlet> [절 …]` | 플레이어의 베타 · 버스트 스킬을 맞는 홍련(계획 `tools/dev/plan/split/skills.md` 6 · 10.5절): 모든 패턴의 모든 틱에서 끊기(`cut1` · `cut2`: 남는 것 없음 · 늦은 타격 없음 · 5틱 안에 바닥 · 무적 틱의 거절 · 필살기 게이지) · 비틀거림과 쉼(`flow`) · 넉다운(`fly`: 날아가는 길 · 방향 · 가장자리 · 이펙트의 틱, `flyx`: 모든 패턴의 다섯 틱마다, `kd`: 클립의 틱 · 피해 · 240틱의 거절, `kdx`: 바닥 · 균형 · `/reload` · 죽음 · 정리와 겹칠 때) · 실드 · 점수가 아직 없는 옛 저장 · 시험 39 · 40 · 41 · 연참 실패(`misc`) · 플레이어를 넘어뜨리는 타격의 목록(`strong`) · 강제 넉다운(`force`: 거절하는 틱 · 넘어지는 중 · 누운 중 · 일어나는 중) · 균형 2칸 + 강제 넉다운(`bal2`, 모든 패턴의 모든 틱에서 `balx`) · 플레이어의 무적(`inv`) · 몸이 5칸 위에 있을 때의 이동 · 판정 · 선택(`air`) · 템페스트의 연타(`train`: 무적인 패턴 · 체력 바닥 · 죽음 · 균형이 끼어도) · 작은 적(`mob`). `<dp>` = 이 꾸러미의 `boss/scarlet` 과 `tools` 를 넣은 `roguelike/` 사본, `<scarlet>` = 이 꾸러미. 모두 돌리면 약 18분: 긴 절(`air` 4분 · `cut1` · `cut2` · `strong` · `balx` 저마다 2분쯤)은 따로 돌리는 것이 빠르다 |
| `test_kit.py` | `<dp> [<rp>]` | 효과 도구: 계약의 이름 · 인자, 모듈이 부르는 모든 킷 호출, 카드 엔진 · 풀, 프리셋 높이(I2: 플레이어 크기 몸의 부르는 높이, S2d 요청 s2d-3) · 수명 · 색, 소품(앉는 돌 위의 병 · 잔 0.19칸 위 이상), `leaves_dark` 의 음수 `n`(뒤쪽 잎: `{n:20}` + `{n:-20}` = 40장), 정리 · 제거, 바닐라 소리, HUD, RP 를 주면 그림 · 아틀라스 · 글꼴; F-I: 보기(`view`) 카메라는 S2d 몸의 가슴(모듈 기본 효과 높이 1.0칸)을 봄, A1 부채의 F5 바닥값 165 px(S2d 의 작은 부채), 롤 90 쐐기 변형의 길이 × 0.78; V2(HR-48): A1 의 효과(부채 · 초승달)는 7틱 중 3틱 이상에서 두 시점 모두 1 500 px(부채의 F5 는 250 px), 다른 효과는 최댓값; (HR-52) 앉는 돌의 병 · 잔은 틱마다 도는 `e/anim` 밖(10틱마다 `e/stay_t`), `bare` 로 바로 사라짐 |
| `test_arena_hr.py` | `<dp>` | 경기장 `hr_field`: 명세 = 레지스트리 · 걷는 원 · 방벽 · 빛 · 식물의 받침(`hr/s1k/vanilla` 태그) · 모습 셋의 절대 채우기 · `dark` 3틱 간격 · 조각 한도 · cmsim 으로 실제 짓기 · `ensure`; V2(HR-55): 1e 의 두 번째 인터프리터는 `-B`(1f: 시험한 트리에 바이트코드를 쓰지 않음) |
| `gen_check_hr.py` | `<dp> --rp <rp>` | 복사본(`tmp/`)에서 이 보스에 닿는 생성기(코어 · 경기장 · 리그 · 킷 · 모듈 · 검사)를 두 번 · 정해진 순서 / 거꾸로 · 소유 경로만 쓰는지 · 리그와 킷의 RP 쪽 두 번 |

- `hr/tests/lib/hrsim.py`(I1b 검증 1차): `kit_on(s)` 이면 효과 도구(`boss/scarlet/fx/**`)가 대역 없이 진짜로 돈다(`azsim` 의 KITS 처럼;
  카드 관리 `fx/e/world` 는 바닐라처럼 예약한 틱 안에서, 같이 부르는 `view/ttl_blank` 도 진짜). `s.kit_hist`(틱마다 효과 도구 몫), `kit_ex(s, 이름)`(킷 호출의 실행자 태그 · 부른 함수 · `#ph`).
- `hr/tests/lib/hrsim.py`: 홍련의 모듈이 부르는 `scarlet/` 만의 플레이어 함수(`player/shift/*` · `player/sk/fx/cancel` · `player/sk/fx/down` · `player/kd/force`)는
  시험할 나무에 없으면 빈 함수로 둔다.
- `hr/tests/lib/hrsim.py`(I1): `#rlk:dash_pass` · `#rlk:cm_pass` 를 데이터팩의 태그 파일대로 푼다(26.3 의 `#minecraft:replaceable` 포함) —
  사본 `cmsim.py` 는 공기와 빛만 통과시켜, 경기장의 마른 풀 · 진홍 뿌리 칸에서 `mv/ok` 가 막혔다(게임에서는 통과).
- 표에 없는 것: `test_gauge.py`(다섯 칸 게이지) · `test_step.py`(공격 사이의 걸음) · `test_blade.py`(칼빛과 칼날) · `test_cine.py` · `test_clips_h1c.py` · `test_contact.py`(컷신 · 전투 클립과 닿는 자리) ·
  `test_actor.py`(컷신 배우) · `test_cam.py` · `test_seq.py`(카메라 잠금과 시퀀스) · `test_flow.py`(처음부터 끝까지) · `test_body.py`(서로 겹치지 않는 몸) · `test_bal_hr.py`(균형 어댑터) ·
  `test_input_hr.py` · `test_metro.py`(패링 입력) · `test_vi.py` · `test_wi.py`(합친 뒤의 검사) · `pat_p2.py`(2페이즈의 세 패턴). 무엇을 보는지는 파일 맨 위에 적혀 있다.

### 3-3. 플레이어의 베타 · 버스트 스킬과 홍련의 대사 표시 (`sk/`; 12-23)

`python3 tools/dev/sim/sk/test_talk.py . [<풀어 둔 리소스팩>]`(몇 초): 대사 23줄마다 액션바에 보낸 글을 클라이언트처럼 풀어, 틱마다 보이는 글자 · 이름 · 진하기 · 자리 · 너비를 본다. 이어지는 두 줄, 건너뛰기, 사망,
컷신의 시작과 끝, `/reload` 도 본다. 리소스팩을 주면 글꼴과 셰이더가 생성기의 것인지도 본다.

`python3 tools/dev/sim/sk/test_skip.py . [<풀어 둔 리소스팩>]`(몇 초): 컷신의 건너뛰기 표시. 장면처럼 `view/skip/tick` 을 틱마다 부르며 SPACE(`#kS view`)를 누르고 놓아, 돌려준 값과 클라이언트가 받는 보스바(이름의 색 · 보이는지 · 차례)를 본다.

버스트 스킬은 `test_burst.py`, 난이도는 `test_diff.py`, 입력은 `test_input.py`, F 와 SPACE · 막기는 `test_keys.py`, 게이지와 스킬 안내는 `test_hud.py`(무엇을 보는지: `skills.md` 9절 · README 7절 8).
키 설정은 환경 변수 `RLK_KEYS` 로 고른다(`full.py`): `A`(처음 값) 점프 = SPACE · 달리기 = 버스트 키, `B` 12-26b 의 것(점프 = F, 웅크리기 = SPACE, 달리기 = 버스트 키), `C` 지금의 것(점프 = F, 달리기 = SPACE, 웅크리기 = 버스트 키), `D` 달리기 = F. 보기: `RLK_KEYS=C python3 tools/dev/sim/sk/test_input.py .` `test_keys.py` 는 넷을 스스로 다 본다.

`python3 tools/dev/sim/sk/test_room.py . [<풀어 둔 리소스팩>] [-v]`(몇 초): 설정의 채팅 메뉴와 스킨을 고르는 흰 방(`settings/**`). 시선과 「방벽을 누르기 시작했다」는 신호를 틱마다 주면서 들어가기 · 누르고 있기(신호가 비는 틱
포함) · 돌리기 · 넘기기 · 고르기 · 나가는 모든 길을 본다. 고른 스킨으로 아바타의 리그와 컷신의 배우가 서는지, 리소스팩을 주면 스킨마다의 파일이 있는지도 본다.

`python3 tools/dev/sim/sk/test_skroom.py . [in pages turn out state keys] [-v]`(모두 10분 안팎; 부분의 이름을 붙이면 그 부분만): 같은 방의 스킬 설명(`settings/room/sk/**`). `rlk:tick` 의 줄을 모두 돌린다(`full.py`). 방과 무대가 파인 땅(맵의 평지)이 있고, 아바타의 몸은 벽과 천장에
막힌다. `in` 은 들어가는 길과 거절, `pages` 는 쪽마다의 클립 · 글쇠가 눌리는 틱 · 장막 · 렌즈의 높이 · 카메라의 칸 · 소리 · 카드 · 틱마다의 명령 수, `turn` 은 화살표와 마름모와 ×, 스킬 도중과 공중에서 넘기기, `out` 은 열네 순간에서 여덟 가지로 끊기,
`state` 는 세 번 돌아본 뒤 플레이어의 점수 · 태그 · 엔티티가 처음과 같은지다. `keys` 는 방에서 누른 손의 키(F · 버리기 · 숫자 · 우클릭 · Alt · 이동)와 공격 · 점프 · 닷지 · 막기 도중에 여는 것이 보여 주기도 플레이어도 바꾸지 않는지다.

`python3 tools/dev/sim/sk/test_skill.py .`(이 꾸러미의 자리에서 바로 돌린다; 1분 남짓). 플레이어의 입력 · `player/tick` · 홍련전을 `rlk:tick` 의 순서로 한 틱에 함께 돌리는 모의기 `full.py`
(`tick.mcfunction` 의 줄 가운데 박자 시계 ~ `player/def/box_end`, `player/tick`, `mboss/main`, `mboss/near_all`, `combat/atkblock_manage` 만; `rlk:load` · `view/tick` · `flow/tick` · `player/death/tick` 은 돌지 않으므로 그쪽은 실서버로 본다)
위에서 에너지 · 입력 · 네 스킬의 타격 틱과 범위 · 추가타 · 홀드 · 슈퍼아머 · 넉다운 · 정리 · 작은 적을 본다. `own.py` 는 모의기에 없던 명령과 플레이어의 입력(든 칸 · 우클릭 · 점프)이다.

`python3 tools/dev/sim/sk/test_beat.py . [clock judge keys move exits mobs many]`: 퍼펙트 닷지의 느린 화면(README 3.3절)을 같은 모의기에서 본다. 시간표(멈춘 틱 · 맞지 않는 틱 · 시야 · 끝), 판정과 보상이 한 번인 것, 도중의 누름,
가는 거리, 어느 틱에 끊겨도(사망 · 연출 · 카메라 · 나감 · `/reload`) 남는 것이 없음, 몹의 정지, 닷지 200번. 디스플레이가 화면에서 고르게 움직이는지는 실서버의 패킷과 클라이언트로 본다.

`python3 tools/dev/sim/sk/test_dodge.py . [way keys walls loose walk table numbers parry]`(1분 안팎): 공격을 피한 닷지가 누르고 있는 쪽으로 1.62칸 가는지(카메라 네 방향 × 키 아홉 가지 × 창의 모든 틱), 쪽마다 맞는 넘기 동작이 나오는지,
벽과 홍련의 몸 앞에서 멈추는지, 작은 몹의 넓은 닷지, 대미지 숫자를 만드는 함수가 남아 있지 않은지, 퍼펙트 패링의 소리 열여덟의 크기를 본다.

### 3-4. 패링 · 닷지 (`cb/tests/`)와 균형치 (`bal/tests/`)
`python3 test_cb.py <dp> [절 …]`: 이 꾸러미에서는 `judge`(무적 · 닷지 · 패링 · 맞음의 순서)와 `boss`(보스 틀의 타격이 판정에 닿는 길) 절만 통과한다. 다른 절과 `bossloop_cb.py` · `beatloop_cb.py` ·
`beatloop_hr.py` · `chainparry.py`(`scarlet` 절)는 다른 캐릭터 · 보스 · 방의 파일을 읽는다. `python3 test_bal.py <dp>`(균형치와 그로기의 단위 시험)도 `roguelike/` 의 몹까지 보므로
이 꾸러미에서는 일부만 통과한다. 고치기 전 트리의 결과와 비교해 쓴다.

### 3-5. 이야기(`story/`)와 라이덴(`rai/`)
부분들은 서로 기대지 않으므로 이름을 붙여 나눠 돌린다. 통과하면 끝이 `0`, 하나라도 어긋나면 `1` 이다. 기대하는 결과는 README 7절 9 · 10.

- `python3 -B story/test_story.py <dp> [static scenes skip slow breaks] [--only a,b,d,g,e,c,f,j,h,i]`: 이야기의 장면을 `rlk:tick` 전체 안에서. 장면마다의 시계 · 카메라 · 배우, 건너뛰기가 내리는 자리, 땅이 늦게 읽힐 때, 어느 틱에 끊겨도 남는 것이 없음.
- `python3 -B story/test_way.py <dp> [new full road cp lessons gate breaks old jumps]`: 새 세계의 첫 틱부터 홍련의 경기장까지의 길 전체. `story/way.py` 가 그 세계다: 팩의 함수를 비우지 않고 첫 틱부터 그대로 부르고, 청크 · 탈것 · 관전 · 나감과 돌아옴을 흉내 낸다. `lessons` 는 홍련이 채팅으로 하는 말 아홉 줄(글자 · 색 · 차례 · 때)과, 늦게 막는 플레이어 · 보통 플레이어가 공터 넷을 지나는 시간과 남은 체력을 본다. `breaks` 가 가장 길다(10분 남짓; `breaks:1/4` 는 끊길 걸음을 넷으로 나눈 첫째 몫만).
- `python3 -B rai/test_static.py <dp> [<rp>] [table clips code ways text names]`: 라이덴 1페이즈의 약속표 = 설계 = 리그. `rai/test_p1.py <dp> [still dist walk parry miss tiers dodge hits greed]`: 패턴 열하나의 타격 · 막기 · 피하기 · 걸음.
  `rai/test_blink.py <dp> [ticks place edge hurt away]`: 순간이동. `rai/test_proj.py <dp> [lance line gap clear]`: 날아오는 창과 바닥의 번개. `rai/test_choice.py <dp> [first near mid far out start rest]`: 고르기와 쉬는 동안의 걸음.
  `rai/test_cut.py <dp> [self skill down groggy floor knee leave death reload abort kill uninstall next]`: 패턴이 끊기는 모든 길. `rai/test_quick.py <dp> [normal extreme free]`: 난이도의 빠르기. `rai/test_evade.py <dp> [once only easy normal hard extreme fish]`: 모든 타격을 하나씩, 그리고 처음부터 끝까지 닷지로만 받기. `rai/test_bots.py <dp> [perfect good average weak walker greedy fighter easy hard extreme | table …]`: 흉내 낸 플레이어의 싸움(길이와 세기).
- 라이덴 2페이즈(이름 끝에 `2`; 기대하는 값은 설계의 표를 손으로 옮긴 `rai/lib2.py` 의 `D2`): `python3 -B rai/test_static2.py <dp> [<rp>] [design table track rig res code text]`: 설계 = 손으로 적은 표 = 약속표 `api2.py` = 리그. `rai/test_p2.py <dp> [still parry held tiers dodge miss chips torn burst stars blinks spears rings clap walk turn dist whole order reel cost ends]`: 패턴 열과 북의 셈.
  `rai/test_quick2.py <dp> [normal extreme beats free]`: 난이도의 빠르기, 들려준 마디 = 치는 마디. `rai/test_evade2.py <dp> [once only easy normal hard extreme fish]`: 닷지로만 받기. `rai/test_cut2.py <dp> [death leave abort kill reload uninstall skill scene next hp]`: 싸움과 장면 c 가 끊기는 모든 길. `rai/test_bots2.py <dp> [perfect average greedy fighter easy hard extreme | table …]`: 갑주를 입은 첫 틱부터 다섯째 북까지의 싸움.
- 라이덴 3페이즈(이름 끝에 `3`, 그리고 `test_out` · `test_seal` · `test_ally` · `test_clock` · `test_end`; 기대하는 값은 `rai/lib3.py` 의 `D3`): `python3 -B rai/test_static3.py <dp> [<rp>] [design table track rig res code text] [old=<목록>]`: 설계 = 손으로 적은 표 = 약속표 `api3.py` = 리그. `rai/test_out.py <dp> [scene calm sink skip start hold cost]`: 다섯째 북이 터진 틱부터 장면 f(갑주가 벗겨진다)를 지나 3페이즈의 첫 틱까지.
  `rai/test_p3.py <dp> [still parry held tiers dodge miss blinks throw gate round rift star catch walk dist order floors ready reel groggy down cost]`: 패턴을 하나씩, 싸움의 차례, 체력이 멎는 곳. `rai/test_seal.py <dp> [floor five wave near ways after]`: 35 % 의 장면 j 와 그 뒤의 한 번. `rai/test_ally.py <dp> [home move guard take part cut leave touch]`: 봉인이 풀린 뒤 곁에서 싸우는 홍련. `rai/test_clock.py <dp> [ring beat count open drum hand tap stay ways | drum:easy,lap3 …]`: 마지막 10 % 의 시계(두드리는 F, 제 박만 누르는 손, 가운데에 머무는 것). `rai/test_end.py <dp> [enter whole skip cost]`: 싸움의 끝, 시계의 셋째 빈틈에서 바닥(1 %)에 닿은 틱이나 그 빈틈이 다한 틱부터 장면 h 를 지나 싸움이 접히기까지.
  `rai/test_quick3.py <dp> [normal extreme laps free]`: 난이도의 빠르기. `rai/test_evade3.py <dp> [once only easy normal hard extreme fish]`: 닷지로만 받기. `rai/test_cut3.py <dp> [death leave abort kill reload uninstall skill scene next]`: 싸움과 장면 f · j · h 가 끊기는 모든 길(`scene:j` 처럼 장면을, `death:seal,lap` 처럼 때를 고를 수 있다). `rai/test_bots3.py <dp> [perfect average greedy fighter dodger easy hard extreme fish idle random whole | table …]`: 3페이즈의 첫 틱부터 시계의 셋째 빈틈까지의 싸움. `whole` 은 1페이즈부터다.
  부분이 많은 것(`test_p2` · `test_cut2` · `test_evade2` 와 3페이즈의 같은 것)은 부분을 나누어 함께 돌리고, `still:drum4,drum5` 처럼 패턴을 고를 수 있다. 오래 걸리는 것은 `test_evade3` 의 `once` 와 `only`, `test_clock` 의 `drum` 과 `hand`, `test_p3` 의 `order` 다.
  `rai/lib.py` 의 `World` 가 라이덴과 아바타와 카메라를 세운다(2페이즈는 그 위의 `rai/lib2.py` 의 `World2`: 둘째 리그 · 북 · 장면 c, 3페이즈는 그 위의 `rai/lib3.py` 의 `World3`: 셋째 리그 · 소용돌이의 팔과 창 · 장면 f · j · h 로 들어가는 길 · 함께 싸우는 홍련 · 마지막 시계). `World3` 은 담아 둔 때로 되돌린다: `ready()` 싸움의 한가한 때(`n='p3'` 체력 60 %, `'low'` 봉인이 풀린 뒤), `seal()` 장면 j 의 마지막 틱, `clock(n)` 시계의 n 바퀴의 바로 앞, `last_open()` 그 셋째 빈틈, `out()` 장면 f 의 처음. `World(…, pace=False)` 는 패턴을 표의 틱 그대로, `pace=True` 는 난이도의 빠르기로 돌린다(봇). `rai/fast.py` 의 지름길이 모의기를 세 배 빠르게 한다(`python3 -B rai/fast.py <dp>` 가 본디 모의기와 같은 싸움을 내는지 본다. `RAI_PLAIN=1` 이면 쓰지 않는다).
- 타의 사이: `python3 -B rai/test_gap.py <dp> [table] [p1] [p2] [p3[:easy,hard,…]]`: 막을 수 있는 이웃한 두 타를 이론상 모두 퍼펙트로 막을 수 있는가. `table` 은 두 보스의 약속표에서 모든 패턴을 난이도의 빠르기(10 · 21 %)로 세고, `p1` `p2` `p3` 은 라이덴의 패턴을 돌려 실제로 닿은 틱의 사이를 잰다(`p3` 은 봉인이 풀린 뒤의 한 번과 시계의 세 바퀴까지, 다섯 난이도에서).

## 4. 균형 탐침 (`hr/review/bal/`)
`hrfair2.py <roguelike> [--out <폴더>] [--jobs 4] [--quick] [--only p1,p2,g,kill]`: 아이템 없는 플레이어 대역이 홍련과 싸워 최대 체력의 몇 %를 잃는지, 얼마 만에 이기는지 잰다.
결과 로그(`*.log`)와 쓰는 법은 그 폴더의 `README.md`. `hr/review/metro/` 는 연참(G1 · G2)을 일정한 박자로 눌러서는 넘길 수 없음을 센 것이다(12-27d 까지의 F 규칙으로. 지금의 규칙으로는 2 ~ 8틱 간격만 `sk/test_keys.py` 의 `mash` 가 본다).

## 5. 그림 도구
- `preview/raiden_preview.py`(numpy z-버퍼 래스터라이저: summon / data merge / tp / function 을 해석하고 RP 의 아이템 정의 · 모델을 읽어 PNG) + `az/understand/rigtech_render.py`(UUID 선택자
  패치; 홍련의 리그는 이것으로):
  `python3 -I az/understand/rigtech_render.py --dp <디버그 dp> --rp <rp> --spawn rlk:boss/<id>/rig/spawn --apply <함수…> --views front,right,iso --light mc -q -o out.jpg`
  (`--strip a..b:step` 필름 띠, `--extent` `--center` `--cols` `--width` `--title`). 디버그 dp = 리그 생성기의 `--debug-dp <폴더>`.
- `hr/actor_sheet.py`(컷신 배우의 클립) · `hr/cine/{shots,built_shots}.py`(컷신 카메라에서 본 그녀) · `hr/h2/{shots,sheets,framing}.py`(카메라마다의 화면과 구도) · `hr/vb/{fightcam,windups}.py`(전투 카메라에서 본 공격,
  예비 동작) · `hr/s1k/render/render_hr.py`(효과 도구) · `cb/fx_sheet.py`(패링 · 닷지의 그림) · `cb/beat_sheet.py`(플레이어의 패링 · 닷지 클립).
