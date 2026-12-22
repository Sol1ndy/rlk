# 3단계: 돌아가는 중 (@s = 플레이어; 매 틱). 검은 화면이 다 덮인 뒤 결과
scoreboard players set @s vBig 3
# 사망 공간에 있는 동안은 그대로 붙들어 둔다(밖에서 옮겨졌으면 아니다)
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] run function rlk:player/death/seat
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
execute if score @s dthT >= #dthFinT tmp run return run function rlk:player/death/finish
scoreboard players add @s dthT 1
