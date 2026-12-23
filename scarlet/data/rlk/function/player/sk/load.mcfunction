# 베타 스킬 · 에너지 · 넉다운 준비 (load 에서 호출, 실행자 없음): 점수판과 조절 값. 규칙과 약속은 tools/dev/plan/split/skills.md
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
# 슈퍼아머 동안 받는 피해(%)
scoreboard players set #saDmg sk 50
# 누워 있는 시간(틱): 지나면 천천히 일어난다. 스페이스바는 그 전에 언제든 / 작은 적이 누워 있는 시간
scoreboard players set #kdLie sk 100
scoreboard players set #kdMob sk 60
# 입력(틱): 숫자를 누른 뒤 이 안에 우클릭하면 그 스킬이 바로(#inAf) · 숫자 없이 우클릭을 누르고 있으면 이만큼 뒤에 고른 스킬이(#inWt; 떼면 그때) ·
#   그렇게 나간 스킬을 숫자로 바꿀 수 있는 처음 틱(#inSw) · 지금 나갈 수 없는 요청을 기억하는 틱(#inBf)
scoreboard players set #inAf sk 10
scoreboard players set #inWt sk 9
scoreboard players set #inSw sk 5
scoreboard players set #inBf sk 10

# ===== 상수 =====
scoreboard players set #120 sk 120
scoreboard players set #8 sk 8

# 에너지는 /reload 에도 남는다. 처음 켜는 것이면 0
execute unless score #be sk matches 0.. run scoreboard players set #be sk 0
execute unless score #bu sk matches 0.. run scoreboard players set #bu sk 0
# 도는 스킬 · 넉다운은 끝난 것으로 한다(아바타의 클립과 잠금은 char/motion/init 이 푼다)
function rlk:player/sk/zero
scoreboard players set #slot sk 0
scoreboard players set #rcG sk 0
scoreboard players set #rcI sk 0
scoreboard players set #nT sk 999
scoreboard players set #flN sk 0
scoreboard players set #flT sk 0
kill @e[type=minecraft:marker,tag=rlk_sk_wv]
tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
tag @e[tag=rlk_skk] remove rlk_skk
function rlk:player/sk/fx/init
