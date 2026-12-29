# 홍련 단독 팩(scarlet/) - 초기 로드. 플레이어 스탯은 고정값(아래 「고정 스탯」)이고 레벨 · 장비 · 원소 · 재화는 없다
data modify storage rlk:config installed set value 1b

# 표시(최종) 스탯: 체력·공격력·방어력은 자연수
scoreboard objectives add maxHealth dummy
scoreboard objectives add curHealth dummy
scoreboard objectives add moveSpeed dummy
scoreboard objectives add atkSpeed dummy
scoreboard objectives add critChance dummy
scoreboard objectives add critDamage dummy

# 내부용
scoreboard objectives add init dummy
scoreboard objectives add pid dummy
scoreboard objectives add hpMaxPrev dummy
scoreboard objectives add tmp dummy
scoreboard objectives add lcSeen dummy
scoreboard objectives add pkbT dummy
scoreboard objectives add devMode dummy
# hudHold: 홍련 연출이 액션바 HUD 를 잠시 비우는 남은 틱(boss/scarlet/seq/*)
scoreboard objectives add hudHold dummy
# opt: 설정에서 고른 것. #lv 난이도(0 쉬움 · 1 보통 · 2 어려움 · 3 극한 · 4 간고등어)와 거기서 나온 값(diff/apply). /reload · rlk:reset 에도 남는다
scoreboard objectives add opt dummy

# 전투/조작
scoreboard objectives add atkCD dummy
scoreboard objectives add comboStep dummy
scoreboard objectives add cboIdle dummy
# 평타를 휘두르는 동안의 잠금(player/swing/tick) · 1인칭 점프 통계(평타 사이 간격에서 뛰면 다음 평타는 1타부터)
scoreboard objectives add swHold dummy
scoreboard objectives add swJump minecraft.custom:minecraft.jump
scoreboard objectives add swungAt dummy
# 12-24c 부터 쓰지 않는 목표(예전 판으로 만든 월드에서 지운다). spkP 는 12-24d 까지, btD · btD0 과 저장소 rlk:bt 의 d · n 은 12-24e 까지
scoreboard objectives remove swT
scoreboard objectives remove swPrev
scoreboard objectives remove spkP
# 12-24f 까지의 대미지 숫자의 수명
scoreboard objectives remove life
scoreboard objectives remove btD
scoreboard objectives remove btD0
data remove storage rlk:bt d
data remove storage rlk:bt n
# 평타: atkStep 이번 타(0..3) · atkHit 판정까지 남은 틱 · atkBuf 선입력한 좌클릭이 살아 있는 틱 / dgBuf 선입력한 닷지
scoreboard objectives add atkStep dummy
scoreboard objectives add atkHit dummy
scoreboard objectives add atkBuf dummy
# 공격을 누른 순간의 이동 키(기다렸다가 나가는 타의 방향: combat/key_mem): atkBF 앞뒤 · atkBS 옆
scoreboard objectives add atkBF dummy
scoreboard objectives add atkBS dummy
scoreboard objectives add dgBuf dummy
scoreboard objectives add intOwner dummy
scoreboard objectives add msid dummy

# 닷지(바닐라 「선택한 아이템 떨어뜨리기」 키; 옛 대쉬의 이동 · 재사용 대기) · 패링(「양손 바꾸기」 키) — 전투 개편 C (player/def/)
# dashCool = 닷지 재사용 대기(틱), dashInvT = 대쉬가 아닌 무적(닷지는 쓰지 않음)
# 시각(gametime) 도장: parAt 받은 F · parLk 이때까지 F 무시 · parHit 그 F 로 막은 틱 · dgAt 닷지 시작 · dgRw 보상을 준 닷지
scoreboard objectives add dashCool dummy
scoreboard objectives add parAt dummy
scoreboard objectives add parLk dummy
scoreboard objectives add parHit dummy
scoreboard objectives add dgAt dummy
scoreboard objectives add dgRw dummy
# 전투 개편 C 의 전역 값(#now 이번 틱 gametime, #dgOpen 퍼펙트 닷지 창이 열림, #dgEnd · #dgKill · #dgBox 시작 자리 상자, 섬광 간격,
# #htAt 막지도 피하지도 못한 타격의 틱, #parN 헛누른 F 가 잇달은 수, #parB 1 = 이번 F 가 그 수를 늘렸다, #parC 이번 F 의 퍼펙트 창이 좁아진 틱(99 = 창이 없다; player/def/press), #dgRf 재사용 대기를 돌려준 닷지, #dgTry 마지막 닷지 시도, #dk… 닷지 키의 되풀이 거르기: player/def/key_ev)
scoreboard objectives add cb dummy
# 빛의 카드(player/def/fx/g/x): 끝나는 나이 · 크기(1000분의 1) · 홍련의 몸 옆의 자리(100분의 1칸)
scoreboard objectives add cbE dummy
scoreboard objectives add cbS dummy
scoreboard objectives add cbX dummy
scoreboard objectives add cbY dummy
scoreboard objectives add cbZ dummy
scoreboard players add #dgBox cb 0
execute unless score #htAt cb matches -2147483648.. run scoreboard players set #htAt cb -1000000
scoreboard players add #parN cb 0
scoreboard players add #parC cb 0
execute unless score #dgRf cb matches -2147483648.. run scoreboard players set #dgRf cb -1000000
execute unless score #dgTry cb matches -2147483648.. run scoreboard players set #dgTry cb -1000000
# 닷지 키를 누르고 있으면 되풀이가 시작되기까지의 틱 #dkD: 알아낸 값은 /reload 에도 남고, 모르면 Windows 의 기본값(0.5초)
execute unless score #dkAt cb matches -2147483648.. run scoreboard players set #dkAt cb -1000000
execute unless score #dkD cb matches 4..25 run scoreboard players set #dkD cb 10
scoreboard players add #dkG cb 0
scoreboard players add #dkS cb 0
scoreboard players set #dkW cb 0
scoreboard players set #dkL cb 0
# round W: #dgMv 지금 닷지 동작(1 제자리 비틀기 · 3 내딛는 걸음 · 4 피한 걸음 · 5 퍼펙트 닷지; round Y: 2 = 더블 닷지의 옆돌기는 없앰). #dgDr = 퍼펙트 닷지의 밀림이 남은 틱
scoreboard players add #dgMv cb 0
# 피해 문맥(한 번 쓰고 지움, player/def/judge): 비어 있는 값으로
scoreboard players set #hcK tmp 0
scoreboard players set #hcC tmp 0
scoreboard players set #hcNP tmp 0
scoreboard players set #hcND tmp 0
scoreboard players set #parT tmp 0
scoreboard players set #pdg tmp 0
scoreboard objectives add dashInvT dummy
scoreboard objectives add dashMoveT dummy
scoreboard objectives add dashPX dummy
scoreboard objectives add dashPZ dummy
# round Z (레인 ZE): 플레이어 NBT 를 매 틱 읽지 않기 위한 기준 스코어 — foodC = foodLevel(player/hunger), hpDmg = 받은 바닐라 피해 통계 ·
# hpDth = 죽은 횟수 · hpOk = 마지막으로 읽은 바닐라 체력이 가득(player/health_tick)
scoreboard objectives add foodC food
scoreboard objectives add hpDmg minecraft.custom:minecraft.damage_taken
scoreboard objectives add hpDth deathCount
scoreboard objectives add hpOk dummy
scoreboard objectives add dashDX dummy
scoreboard objectives add dashDZ dummy
scoreboard objectives add dashUX dummy
scoreboard objectives add dashUZ dummy

# 몹
scoreboard objectives add stunT dummy

# 공격력(고정, player/stats)
scoreboard objectives add atk dummy

# 방어력(고정, player/stats)
scoreboard objectives add def dummy

# 체력 처리
scoreboard objectives add dead dummy
# round D (레인 DS): 사망 연출(player/death/*) — dthP 단계(1 쓰러지는 중 · 2 사망 공간 · 3 돌아가는 중) · dthT 그 단계의 틱
scoreboard objectives add dthP dummy
scoreboard objectives add dthT dummy
# 설정(rlk:settings): 채팅의 글을 누르면 오는 트리거. /trigger 의 바닐라 답에 이름이 보이므로 비워 둔다(flow/init 의 flRetry 와 같다)
scoreboard objectives add rlkSet trigger
scoreboard objectives modify rlkSet displayname {text:"",font:"minecraft:default"}
# 입은 스킨 #skin opt: 1 라피 · 2 2B · 3 이브(settings/skin/set). 아직 없으면 라피
execute unless score #skin opt matches 1..3 run scoreboard players set #skin opt 1

# 바닐라 체력 고정값 적용 여부
scoreboard objectives add vhp dummy

# 몹 기준 체력(mob/hp_init · mboss/body_setup)
scoreboard objectives add mhp0 dummy

# 시점 시스템(숄더뷰): 설정·계산용(#이름) / 아바타 번호 / 몹의 지난 위치(어그로 다시 끌기 판단)
scoreboard objectives add view dummy
scoreboard objectives add avId dummy
# 키의 층(player/key/tick): 앞 틱의 값은 /reload 에도 이어 간다(누르고 있던 키가 새로 누른 것이 되지 않게). 알아낸 키 설정(#kyL · #kyP opt)도 남는다
scoreboard players add #kJp view 0
scoreboard players add #kNp view 0
scoreboard players add #kPp view 0
scoreboard players add #kNd view 0
scoreboard players add #kF view 0
scoreboard players add #kH view 0
scoreboard players add #kS view 0
scoreboard players add #kB view 0
scoreboard players add #kQ view 0
scoreboard players set #kSl view 0
scoreboard players add #kRn view 0
scoreboard players add #kFe view 0
scoreboard players add #kFl view 0
scoreboard players add #kWj view 0
scoreboard players set #kFn view 0
scoreboard players set #kSn view 0
execute unless score #kFt view matches 0.. run scoreboard players set #kFt view 99
execute unless score #kWt view matches 0.. run scoreboard players set #kWt view 99
execute unless score #kPt view matches 0.. run scoreboard players set #kPt view 99
scoreboard players set #kOn view 1
# 왼손의 채움 아이템을 이 팩의 것으로 새로 만든다(player/hotbar/fill)
scoreboard players reset #stE view
# 막는 동안의 걸음(player/def/slow): 속도의 % 와 남은 일
scoreboard players set #gdV view 100
scoreboard players set #gdA view 1

# 몹 체력(스코어): 현재 / 최대
scoreboard objectives add mhpC dummy
scoreboard objectives add mhpM dummy
# round Z (레인 ZE): 머리 위 체력바에 마지막으로 쓴 폭 / 체력 / 최대 체력 (mob/tick 이 바뀐 틱에만 디스플레이에 씀)
scoreboard objectives add hbW dummy
scoreboard objectives add hbH dummy
scoreboard objectives add hbM dummy

# 살짝 전진 남은 틱
scoreboard objectives add stepT dummy

# 효과음 묶음(snd/): 같은 틱에 같은 소리를 겹쳐 내지 않는 표식(#k<n> snd)
scoreboard objectives add snd dummy

# 숄더뷰: 가드가 조준선 쪽을, 스킬이 고른 적을 보는 남은 틱(view/aim)
scoreboard objectives add vAimT dummy

# 화면 제목: 다른 제목이 떠 있는 남은 시간
scoreboard objectives add ttlT dummy

# 대쉬: 이번 대쉬에서 단차를 넘은 횟수
scoreboard objectives add dashUpN dummy

# 접속 끊음 횟수(다시 접속하면 player/join/rejoin → rlk:flow/on_join)
scoreboard objectives add rlkLeave minecraft.custom:minecraft.leave_game

# 시점: 큰 제목이 떠 있는 동안 조준점 쉬기 · 지난 틱의 ttlT
scoreboard objectives add vBig dummy
scoreboard objectives add vTtp dummy

# 닷지 키(바닐라 「선택한 아이템 떨어뜨리기」 키)를 누른 횟수(player/def/input → key_ev 가 비운다)
scoreboard objectives add dgKey minecraft.custom:minecraft.drop

# F5 위쪽 시점: 웅크리기 직전 상태 · 우클릭(사용 중) 표시 · 누른 틱 수
scoreboard objectives add rcU dummy
scoreboard objectives add rcT dummy

# 사이드바는 쓰지 않는다(12-22c: 빈 목표 「스택」의 제목 상자가 화면 오른쪽에 남던 것. 예전 판으로 만든 월드에서도 지운다)
scoreboard objectives remove stacks

# 죽어도 인벤토리를 떨구지 않음(무기 아이템이 쏟아지지 않게)
gamerule keep_inventory true

scoreboard players set #10 tmp 10

# round D (레인 DM): 사망 동작의 시간표 — player/death/pose_on 을 부른 틱에서 센 틱. #dmKnee 두 무릎이 바닥에 닿는 틱(쿵 소리), #dmHead 고개가 다 떨어진 틱,
#   #dmLen 끝 자세가 된 틱(그 뒤로는 멈춰 있음). 동작의 원본은 tools/player_motion/beat/clips.json 의 death(marks · length): 여기 값만 바꾸면
#   생성기가 멈춘다 — 클립을 고치고 이 세 줄을 맞춘 뒤 다시 생성한다
scoreboard players set #dmKnee tmp 12
scoreboard players set #dmHead tmp 22
scoreboard players set #dmLen tmp 26
# 사망 공간(player/death/room_build: x 113~127 · z 0~10, 청크 (7,0))은 항상 불러와 둔다
forceload add 113 0 127 10
# round D (레인 DS): 사망 연출의 시간표(틱; 체력이 0 이 된 틱 = 0). #dthFade 화면이 어두워지기 시작(레인 DM 의 #dmHead 가 있으면 그보다 #dthFadeBf 틱 앞이
#   우선) · #dthFadeN 어두워지는 길이 · #dthRoom 검은 화면 아래에서 사망 공간으로 · #dthLift 검은 화면이 걷히기 시작 · #dthLiftN 걷히는 길이 · #dthBtn 버튼이
#   반응하기 시작(다 걷힌 틱) / 「돌아가기」: #dthOut 검어지는 길이 · #dthOutH 다 검은 채로 기다리는 틱(그 뒤 결과) · #dthIn 돌아간 자리가 밝아지는 길이
scoreboard players set #dthFade tmp 20
scoreboard players set #dthFadeBf tmp 2
scoreboard players set #dthFadeN tmp 30
scoreboard players set #dthRoom tmp 52
scoreboard players set #dthLift tmp 58
scoreboard players set #dthLiftN tmp 12
scoreboard players set #dthBtn tmp 70
scoreboard players set #dthOut tmp 10
scoreboard players set #dthOutH tmp 2
scoreboard players set #dthIn tmp 15
# /reload 가 연출 중에 왔으면 이어 가지 않고 '돌아가기'의 결과로 마무리한다(player/death/tick 이 다음 틱에)
execute if score #dthOn tmp matches 1 run scoreboard players set #dthOn tmp 2
# 흰 방에 있었으면 그것도 이어 가지 않고 돌려보낸다(settings/room/tick 이 다음 틱에)
execute if score #wdOn tmp matches 1 run scoreboard players set #wdOn tmp 2
# 숄더뷰: 걷던 중에 방향이 바뀔 때 속도가 한 틱에 바뀌는 크기(칸/틱 × 10000; 걷는 속도의 절반: view/steer. 몸이 도는 빠르기는 tools/build_player_runtime.mjs 의
# EASE · 되돌아서는 동작은 moves.mjs 의 TURN) · 가드가 조준선 쪽을 보는 시간(틱: view/face_lock)
scoreboard players set #viewAcc tmp 1080
scoreboard players set #viewAimHold tmp 15
# 기본 공격에 맞은 몹: 경직 시간(틱) / 밀려나는 세기(칸/틱 × 1000. 바닐라 넉백 = 400, 0 이면 안 밀림)
scoreboard players set #stunBasic tmp 2
scoreboard players set #kbBasic tmp 180
# 4타(내려찍기)의 경직 · 밀림
scoreboard players set #stunFin tmp 8
scoreboard players set #kbFin tmp 320
# 닷지(player/dash): 재사용 대기(틱) — 누르면 #dashCoolT(아무것도 피하지 못한 닷지), 그 닷지가 공격을 피하면(퍼펙트 · 넓은 닷지)
# #dashCoolHitT 가 되게 차이만큼 돌려준다(닷지 한 번에 한 번, player/def/dg_refund). 이 팩은 각인이 없어 두 값이 고정이다
# 12-29(사용자: 「닷지의 쿨타임이 너무 길어」): 18 · 12 였다. 10 = 닷지 동작의 길이, 6 = 퍼펙트 닷지의 느린 화면이 끝나고 발이 땅에 닿는 틱
scoreboard players set #dashCoolT tmp 10
scoreboard players set #dashCoolHitT tmp 6
# 패링 창(#parW3 · #parW2 · #parW1)과 닷지 창(#dgPW · #dgLW)은 난이도에서 나온다: diff/apply. 넓은 닷지(#dgLW)가 통하는 적: 0 일반만, 1 정예까지
scoreboard players set #dgLooseC tmp 1
# 받은 F 뒤 다시 받지 않는 시간(틱; player/def/press). 12-29(사용자: 「이론상 모든 공격을 퍼펙트 패링할 수 있어야 한다」): 12 였다. 보스의 막을 수 있는 두 타는
# 가장 가까울 때 실제 4틱 사이이고 사람이 다시 누르는 데는 두 틱이 걸리므로, 앞의 F 가 헛누름이었어도 다음 타에 맞춰 누른 F 는 늘 받는다
scoreboard players set #parGap tmp 2
# 막은 뒤, 또는 늦게 누른 F(막지도 피하지도 못한 타격에서 #parLate 틱 안) 뒤: 다음 틱부터 받는다
scoreboard players set #parChain tmp 1
scoreboard players set #parLate tmp 5
# 연타: 헛누른 F 뒤 이 틱 안에 또 누르면 잇달아 헛누른 것으로 센다(#parN cb). 둘이면 퍼펙트의 창이 2틱 좁고 셋부터는 퍼펙트가 없다. 기다리는 시간은 길어지지 않는다
scoreboard players set #parNear tmp 14
# 2단계 · 1단계가 남기는 피해(%)
scoreboard players set #parKeep2 tmp 20
scoreboard players set #parKeep1 tmp 50
# round V: 퍼펙트 패링 · 퍼펙트 닷지의 박자(1 = 세계를 멈추고 / 늦춘다, 0 = 효과만; player/def/beat/*). 지금까지 멈춘 틱 수 #btLag cb 는
# 전투 시계의 일부라 지우지 않는다. /reload 가 박자 중이었어도 아무것도 멈춘 채 남지 않는다(beat/reset)
scoreboard players set #btOn tmp 1
# 1 = 보스가 이어 치는 중(마지막 타 앞): 퍼펙트 패링이 세계를 멈추지 않고 작은 빛만 낸다. 퍼펙트 닷지의 느린 화면은 늘 있다(boss/raiden 이 패턴마다 켜고 끈다)
scoreboard players set #btRun tmp 0
scoreboard objectives add btTp dummy
scoreboard objectives add pbGlow dummy
scoreboard objectives add pbTint dummy
# round D (레인 DM): 사망 동작(char/motion/death/*, 생성기 tools/build_player_beat.mjs) — dmOn 자세가 켜짐(#on dmOn = 누군가 켜 둠) · dmT 보여 준 프레임
scoreboard objectives add dmOn dummy
# 이야기의 장면(rlk:story/**)
scoreboard objectives add st dummy
scoreboard objectives add dmT dummy
function rlk:player/def/beat/reset
# 패링 불가 공격의 섬광: 같은 공격자에게 다시 띄우지 않는 간격(틱)
scoreboard players set #npGap tmp 10
# ===== 기본 공격(4타 콤보: combat/request) =====
# #atkH1..4 누른 틱부터 판정까지(틱) · #atkG1..4 다음 타를 받기까지(틱). 동작의 타격 틱 · 이음 틱(tools/player_motion/avatar/moves.mjs 의
# hit_ticks · chain_tick)과 같아야 한다: 다르면 node tools/build_player_rig.mjs 가 멈춘다. 계수는 char/load_cur 의 na1..na4
scoreboard players set #atkH1 tmp 2
scoreboard players set #atkH2 tmp 2
scoreboard players set #atkH3 tmp 3
scoreboard players set #atkH4 tmp 5
scoreboard players set #atkG1 tmp 6
scoreboard players set #atkG2 tmp 6
scoreboard players set #atkG3 tmp 7
scoreboard players set #atkG4 tmp 13
# 선입력: 아직 칠 수 없을 때 누른 좌클릭을 기억하는 틱 · 닷지 재사용 대기가 이 틱 안으로 남았을 때 누른 닷지를 기억(#dgBufT 틱까지)
scoreboard players set #atkBufT tmp 7
scoreboard players set #dgBufIn tmp 5
scoreboard players set #dgBufT tmp 8
# 다음 타를 받기 시작한 뒤 이 틱 수 안에 치면 콤보가 이어진다(넘기면 1타부터)
scoreboard players set #cboT tmp 12

# 바닐라 체력 고정값 × 100 (player/init, player/vhp_fix 의 1024 과 같아야 함)
scoreboard players set #vhp100 tmp 102400
# 피격: 받는 원피해 = 바닐라 피해(하트 반 칸 = 1) × #mobDmgMul / 방어력 공식 = 원피해 × #defK / (#defK + 방어력)
#   #defK 160 = roguelike/ 의 16레벨 몹이 때릴 때의 K(100 + 4 × 15). 이 팩은 몹 레벨이 없어 이 값 하나로 고정한다
scoreboard players set #mobDmgMul tmp 5
scoreboard players set #defK tmp 160
# ===== 고정 스탯(조절 지점) =====
# roguelike/ 의 레벨 · 아이템 · 각인 대신 쓰는 플레이어 스탯(player/stats 가 매 접속 · 리로드 · init 에 적용). 기준: 홍련을 만나는 16레벨
#   무난한 빌드(hr_split.md). 체력 #stHp · 공격력 #stAtk · 방어력 #stDef · 치명타 확률(%) #stCrC · 치명타 피해(%) #stCrD
#   받는 피해(%) #stIn · 주는 피해(%) #stOut 은 난이도에서 나온다: diff/apply
#   12-23d(사용자 「주는 피해와 받는 피해 모두 늘려. 50%정도」): 공격력 18 → 27, 받는 피해 100 → 150
#   12-24e(사용자 「받는 대미지를 좀 키우고, 주는 대미지는 좀 낮춰」): 공격력 27 → 22, 받는 피해 150 → 190
#   12-24g(사용자 「받는 피해 +20%」, 보통 난이도): 받는 피해 190 → 228(공격력은 22 그대로. 「대미지 -30%」는 템페스트에만: player/sk/load)
#   이동 속도 · 공격 속도는 100% 고정(player/stats). 평타 계수는 char/load_cur 의 na1..na4(100 · 100 · 110 · 140 %)
scoreboard players set #stHp tmp 268
scoreboard players set #stAtk tmp 22
scoreboard players set #stDef tmp 38
scoreboard players set #stCrC tmp 10
scoreboard players set #stCrD tmp 150

# 시점 시스템(숄더뷰): 걷는 속도(칸/틱 × 10000, 이동 속도 100% 기준). 달리기는 없다(「달리기」 키 = 버스트 키: player/def/input)
scoreboard players set #viewWalk tmp 2159
# view/idle · lead_put 의 상수
scoreboard players set #zero view 0
scoreboard players set #c10000 view 10000
scoreboard players set #2 tmp 2

# 상수
scoreboard players set #1000 tmp 1000
scoreboard players set #100 tmp 100
scoreboard players set #neg1 tmp -1
scoreboard players set #c41 tmp 41
scoreboard players set #hb80 tmp 160
scoreboard players set #st3 tmp 3
scoreboard players set #st4 tmp 4
scoreboard players set #st10 tmp 10

function rlk:char/setup
# 난이도에서 나오는 값: 받는 피해 · 주는 피해 · 패링과 닷지의 창 · 패링 도우미 소리 · 평타 2타의 에너지
function rlk:diff/apply
# 베타 스킬 · 에너지 · 넉다운(점수판 sk 와 조절 값), HUD
function rlk:player/sk/load
# 홍련의 대사 표시(tools/build_dialogue.py)
function rlk:view/talk/load
# 컷신의 건너뛰기 표시(tools/build_skip.py)
function rlk:view/skip/load
function rlk:player/hud/setup
# 서버 시작·/reload 뒤 첫 틱에 시점 엔티티를 새로 만든다(view/fresh)
scoreboard players set #vFresh view 1
# F5 위쪽 시점: 카메라 거리(칸) · 받침 크기(1 = 머리 위 약 1칸, 0.5 = 0.5칸, 1.5 = 1.5칸)
execute unless data storage rlk:view ride run data modify storage rlk:view ride set value {d:3.5d,s:0.5d}
# 카메라 거리·높이 기본을 한 칸씩 당긴 판(ridev 2): 한 번만 '보통'으로 맞춤
execute unless data storage rlk:view {ridev:2} run data modify storage rlk:view ride set value {d:3.5d,s:0.5d}
data modify storage rlk:view ridev set value 2
execute unless score #avId view matches 0.. run scoreboard players set #avId view 0
# 없앤 숄더뷰 카메라의 저장값(위치 · 따라오기 · 작업 칸)
data remove storage rlk:view cam
data remove storage rlk:view opt
data remove storage rlk:view optv
data remove storage rlk:view st
data remove storage rlk:view pr
# 12-24e 의 사망 화면 포인터가 월드에 남긴 저장값(지금 것은 rlk:ptr)
data remove storage rlk:death ptr
data remove storage rlk:death ptr0
team add rlk_cam
team modify rlk_cam seeFriendlyInvisibles false
# 경직용 팀: 몸(1인칭의 플레이어 / 숄더뷰의 아바타)이 들어 있고, 경직 중인 몹이 잠깐 들어온다
team add rlk_stun
team modify rlk_stun seeFriendlyInvisibles false
execute as @e[tag=rlk_av] run function rlk:view/av_drop
kill @e[tag=rlk_view]
# 12-23d 까지의 판이 늘 불러와 두던 옛 기본 경기장의 자리(청크 9개)를 푼다
execute in minecraft:overworld run forceload remove 176 -16 223 31

# 접속 중인 플레이어 초기화
execute as @a[tag=player] unless score @s init matches 1 run function rlk:player/init
# 전투 개편 C 전에 저장된 플레이어: 패링 · 닷지 시각 도장(대쉬 충전은 없어짐)
execute as @a[tag=player] unless score @s parHit matches -2147483648.. run function rlk:player/def/reset

# 리로드 시 재생성: 클릭 감지 인터랙션 / 체력바 / 몹 실드
kill @e[type=minecraft:interaction,tag=atkBlock]
kill @e[type=minecraft:interaction,tag=atkStrike]
tag @e remove rlk_mob
kill @e[tag=rlk_hb_bg]
kill @e[tag=rlk_hb_fg]
kill @e[tag=rlk_hb_num]
kill @e[tag=rlk_mshield]

# 이 판의 도장(화면에는 띄우지 않는다. 보기: /data get storage rlk:config build). 판마다 고친다(README 12.1)
data modify storage rlk:config build set value "12-29 F 와 닷지의 대기를 줄이고 보스의 공격력을 올린다"
# 12-24f 부터 쓰지 않는 퍼펙트 닷지 잔상의 팀과 먼 고정 청크(예전 판으로 만든 월드에서 지운다)
team remove rlk_cbred
execute in minecraft:overworld run forceload remove 1000000 1000000
# 상수
scoreboard players set #4 tmp 4

# 리로드 중 남은 짧은 피격 이동/방향 표식 정리
kill @e[tag=rlk_plkb]
kill @e[tag=rlk_plkb_source]
kill @e[tag=rlk_melee_origin]

# 아바타 리그(생성: tools/build_player_rig.mjs): 점수를 만들고 리그를 새로 세우게 한다
function rlk:char/motion/init

# 리소스팩 보스바(tools/build_bossbar.py)
function rlk:bossui/init
# 중간보스 틀(tools/build_mboss_core.py): 점수 · 보스바 · 레지스트리 · 경기장 확인, 진행 중 전투는 체력 유지
function rlk:mboss/init
# 균형치 · 그로기(tools/build_balance.py): 점수 · 조절값 · 마름모 줄 표
function rlk:bal/load
# 고정 스탯을 지금 접속 중인 플레이어에 적용(리로드로 바뀐 값 반영; 새 플레이어는 player/init, 다시 들어온 플레이어는 player/join/rejoin 이 부른다)
execute as @a[tag=player] run function rlk:player/stats
# 흐름(flow/**): 점수 · 안내 글 표 · 이야기 맵의 세계 규칙 · 맵(rlk:field/init; 처음 로드면 맵 짓기 시작). on_join 보다 먼저
function rlk:flow/init
# 흐름 훅: 리로드 때 접속 중인 플레이어(전투 중이 아닐 때). 받는 쪽은 rlk:flow/on_join(리로드면 자리를 옮기지 않음)
execute unless score #mbLive mb matches 1 unless score #spOn mb matches 1 as @a[tag=player] at @s run function rlk:flow/on_join
