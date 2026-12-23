# 베타 스킬의 입력 (@s = 플레이어, at @s; player/def/input 의 끝, 매 틱). 규칙: tools/dev/plan/split/skills.md 3절
#   #slot 고른 칸의 스킬(0 = 없음) · #new 이 틱에 새로 고른 스킬 · #nT 숫자를 누른 지 몇 틱 · #rcG 우클릭을 누르고 있다고 보는 남은 틱 · #prs 이 틱에
#   우클릭을 새로 누름 · #q 이 틱의 요청(1 ~ 4 스킬, 5 그냥 우클릭) · #rq · #rqT 기억한 요청과 남은 틱 · #rdy 준비 자세의 틱(0 = 아님)
# 고른 칸. 패링 키를 누른 틱에는 손에 든 것이 왼손에 가 있어 오른손이 비어 있다: 앞의 값을 그대로 둔다
scoreboard players operation #slP sk = #slot sk
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/sk/in/slot
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] unless items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/sk/in/slot_n
scoreboard players set #new sk 0
execute unless score #slot sk = #slP sk if score #slot sk matches 1.. run scoreboard players operation #new sk = #slot sk
scoreboard players add #nT sk 1
execute if score #new sk matches 1.. run scoreboard players set #nT sk 0
# 우클릭의 신호(#rcI; combat/rclick_do)는 누른 틱과, 누르고 있는 동안 4틱마다 온다(앞뒤로 한 틱 흔들린다). 앞 신호에서 3 ~ 5틱 뒤의 것은 누르고 있는
# 것, 그보다 이르거나 늦은 것은 새로 누른 것. 뗀 것은 신호가 5틱 동안 없으면 안다(#rcG 1 이하)
execute if score #rcG sk matches 1.. run scoreboard players remove #rcG sk 1
scoreboard players set #prs sk 0
execute if score #rcI sk matches 1 unless score #rcG sk matches 1..3 run scoreboard players set #prs sk 1
execute if score #rcI sk matches 1 run scoreboard players set #rcG sk 6
scoreboard players set #rcI sk 0
# 쓸 수 없는 상태: 쓰러짐 · 연출 카메라 · 넉다운
execute if score @s dead matches 1 run return run function rlk:player/sk/in/off
execute if score @s dthP matches 1.. run return run function rlk:player/sk/in/off
execute if entity @s[tag=rlk_mb_camh] run return run function rlk:player/sk/in/off
execute if score #kd sk matches 1.. run return run function rlk:player/sk/in/off
# 이 틱의 요청: 우클릭을 누른 채(또는 준비 자세에서) 숫자 · 숫자 바로 뒤의 우클릭 · 그냥 우클릭
scoreboard players set #q sk 0
execute if score #new sk matches 1.. if score #rcG sk matches 2.. run scoreboard players operation #q sk = #new sk
execute if score #new sk matches 1.. if score #rdy sk matches 1.. run scoreboard players operation #q sk = #new sk
execute if score #new sk matches 1.. if score #imp sk matches 1 if score #t sk <= #inSw sk run scoreboard players operation #q sk = #new sk
execute if score #prs sk matches 1 if score #nT sk <= #inAf sk if score #slot sk matches 1.. run scoreboard players operation #q sk = #slot sk
# (「단축 바 슬롯 9」를 우클릭에 함께 지정하면 누른 틱에 고른 칸이 9번으로 바뀐다: 방금 누른 숫자는 앞 틱의 칸이다. README 11.8)
execute if score #prs sk matches 1 if score #nT sk <= #inAf sk if score #slot sk matches 0 if score #slP sk matches 1.. run scoreboard players operation #q sk = #slP sk
execute if score #prs sk matches 1 if score #q sk matches 0 run scoreboard players set #q sk 5
execute if score #q sk matches 1..4 run scoreboard players set #nT sk 999
# 스킬이 도는 중 · 추가타를 기다리는 중 · 그 밖
execute if score #id sk matches 1.. run function rlk:player/sk/in/run
execute if score #id sk matches 0 if score #gr sk matches 1.. if score #q sk matches 1.. run function rlk:player/sk/in/late
execute if score #id sk matches 0 if score #q sk matches 1.. run function rlk:player/sk/in/ask
# 추가타 → 준비 자세 → 기억한 요청
execute if score #gr sk matches 1.. run function rlk:player/sk/in/chain
execute if score #rdy sk matches 1.. run function rlk:player/sk/in/ready
execute if score #rq sk matches 1.. run function rlk:player/sk/in/try
