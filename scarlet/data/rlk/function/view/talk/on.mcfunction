# 그림을 연다. 자리(#tkP sk): 컷신(hudHold 1~)에서는 0 = 화면 아래, 전투 중에는 1 = 홍련의 체력바 아래. 같은 자리에 이미 떠 있으면 그대로 이어 쓴다
scoreboard players set #tkQ sk 1
execute if entity @a[tag=player,scores={hudHold=1..}] run scoreboard players set #tkQ sk 0
# (그림이 키뿐이던 것이면 새로 연다)
execute if score #tkK sk matches 1 run scoreboard players set #tkA sk 0
scoreboard players set #tkK sk 0
execute if score #tkA sk matches 1 if score #tkP sk = #tkQ sk run return 0
scoreboard players operation #tkP sk = #tkQ sk
data modify storage rlk:talk d set from storage rlk:talk def
scoreboard players set #tkF sk 0
scoreboard players set #tkA sk 1
