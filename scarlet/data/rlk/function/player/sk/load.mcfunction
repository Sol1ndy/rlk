# 스킬 · 에너지 · 넉다운 준비 (load 에서 호출, 실행자 없음): 점수판과 조절 값. 규칙과 약속은 tools/dev/plan/split/skills.md
scoreboard objectives add sk dummy
# 검기(쇼크 웨이브)의 남은 틱 · 작은 적의 넉다운이 남은 틱
scoreboard objectives add skL dummy
scoreboard objectives add kdT dummy

# ===== 조절 지점 =====
# 에너지(네모 수; 네모 넷 = 한 칸): 가득 · 퍼펙트 패링(베타) · 퍼펙트 닷지(버스트) · 평타 2타와 4타(베타) · 스킬 하나의 소모량
scoreboard players set #enMax sk 32
scoreboard players set #gPP sk 2
scoreboard players set #gPD sk 3
scoreboard players set #gHit sk 1
scoreboard players set #cost sk 8
# 버스트 스킬 하나하나의 소모량(네모): 퍼니싱 엣지 · 라이징 브레이크 · 오버 드라이브 · 템페스트
scoreboard players set #cb1 sk 12
scoreboard players set #cb2 sk 12
scoreboard players set #cb3 sk 12
scoreboard players set #cb4 sk 16
# 계수(공격력의 %): 트리플렛 세 타 · 쿼드러플렛 / 슬래시 · 크레센트 슬래시 / 실드 브레이커 · 듀얼 브레이커의 한 발 / 쇼크 웨이브 두 검기 · 크로스 웨이브
scoreboard players set #c11 sk 160
scoreboard players set #c12 sk 160
scoreboard players set #c13 sk 200
scoreboard players set #c14 sk 340
scoreboard players set #c21 sk 460
scoreboard players set #c22 sk 300
scoreboard players set #c31 sk 220
scoreboard players set #c32 sk 240
scoreboard players set #c41 sk 150
scoreboard players set #c42 sk 150
scoreboard players set #c43 sk 240
# 버스트: 퍼니싱 엣지 / 라이징 브레이크 / 오버 드라이브의 한 바퀴 / 템페스트의 검광 하나(열 번) · 마지막 타(12-24g 에 -30 %, 사용자: 110 · 1300 에서. 다 맞으면 526 → 370)
scoreboard players set #c51 sk 900
scoreboard players set #c52 sk 1200
scoreboard players set #c53 sk 250
scoreboard players set #c54 sk 78
scoreboard players set #c55 sk 910
# 오버 드라이브: 도는 틱(20초) · 근접 피해(%) · 평타가 더 빨라지는 몫(%)
scoreboard players set #odL sk 400
scoreboard players set #odD sk 135
scoreboard players set #odS sk 35
# 템페스트의 회복(최대 체력의 만분율): 검광 하나(열 번) · 마지막 타. 다 맞으면 15.75 %(12-24g 에 1.5배. 12-24e 는 10.5 %, 그 전은 35 %)
scoreboard players set #hl1 sk 135
scoreboard players set #hl2 sk 225
# 슈퍼아머 동안 받는 피해(%)
scoreboard players set #saDmg sk 50
# 누워 있는 시간(틱): 지나면 천천히 일어난다. 스페이스바는 누운 지 #kdUp 틱부터 언제든(맞은 지 14 + #kdUp 틱) / 작은 적이 누워 있는 시간
scoreboard players set #kdLie sk 100
scoreboard players set #kdUp sk 2
scoreboard players set #kdMob sk 60
# 입력(틱): 우클릭과 숫자가 이 안에 함께 눌리면 그 스킬(#inAf; 순서는 상관없다) · 지금 나갈 수 없는 요청을 기억하는 틱(#inBf)
scoreboard players set #inAf sk 10
scoreboard players set #inBf sk 10

# ===== 상수 =====
scoreboard players set #120 sk 120
scoreboard players set #8 sk 8
scoreboard players set #3 sk 3
scoreboard players set #90 sk 90

# 에너지는 /reload 에도 남는다. 처음 켜는 것이면 0
execute unless score #be sk matches 0.. run scoreboard players set #be sk 0
execute unless score #bu sk matches 0.. run scoreboard players set #bu sk 0
execute unless score #od sk matches 0.. run scoreboard players set #od sk 0
scoreboard players set #odA sk 0
scoreboard players set #far sk 0
# 도는 스킬 · 넉다운은 끝난 것으로 한다(아바타의 클립과 잠금은 char/motion/init 이 푼다)
function rlk:player/sk/zero
scoreboard players set #slot sk 0
scoreboard players set #ix sk 0
scoreboard players set #btU sk 1
scoreboard players set #pT sk 999
scoreboard players set #sgT sk 999
scoreboard players set #shT sk 0
scoreboard players set #tmB sk -1000000
scoreboard players set #c9 sk 0
scoreboard players set #c1 sk 0
scoreboard players set #d1 sk 0
# 키 설정에서 알아낸 것(player/sk/in/moved)은 /reload 에도 남는다. 새 월드에서는 권하는 설정 (나)(README 11.8)로 보고 시작한다: 첫 우클릭부터 맞는다. (가)면 첫 명령에서 알아낸다
execute unless score #lay sk matches -3..5 run scoreboard players set #lay sk 2
execute unless score #layS sk matches -3..3 run scoreboard players set #layS sk 0
scoreboard players set #md sk 1
scoreboard players set #sT sk 99
scoreboard players set #sS sk 1
scoreboard players set #qb sk 0
scoreboard players set #pnB sk 0
scoreboard players set #rcG sk 0
scoreboard players set #rcS sk 0
scoreboard players set #rcI sk 0
scoreboard players set #nT sk 999
scoreboard players set #flN sk 0
scoreboard players set #flT sk 0
scoreboard players set #flB sk 0
scoreboard players set #hNb sk 0
kill @e[type=minecraft:marker,tag=rlk_sk_wv]
tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
tag @e[tag=rlk_skk] remove rlk_skk
function rlk:player/sk/fx/init
