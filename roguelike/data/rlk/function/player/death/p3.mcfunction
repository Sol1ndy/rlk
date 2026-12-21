# 3단계: 돌아가는 중 (@s = 플레이어; 매 틱). 검은 화면이 다 덮인 뒤 결과
scoreboard players set @s vBig 3
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
execute if score @s dthT >= #dthFinT tmp run return run function rlk:player/death/finish
scoreboard players add @s dthT 1
