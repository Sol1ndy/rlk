# 발소리 (@s = 표식, at @s; flow/cp/walk · run · turn · wheel · brisk: 동작의 왼발(클립의 0틱) · 오른발(6틱, 달리기는 5틱)이 닿는 틱). 문 앞의 얕은 물에 놓인 디딤돌에서는 돌의 소리
execute if block ~ 200 ~ minecraft:barrier run return run playsound minecraft:block.stone.step hostile @a[tag=player] ~ ~ ~ 0.25 0.85
execute if score @s hrRigT matches 5..6 run return run playsound minecraft:block.grass.step hostile @a[tag=player] ~ ~ ~ 0.2 0.95
playsound minecraft:block.grass.step hostile @a[tag=player] ~ ~ ~ 0.2 1.05
