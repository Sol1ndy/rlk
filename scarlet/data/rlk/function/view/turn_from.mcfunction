# 걷기 시작(또는 조준이 풀린 뒤 첫 걸음): 보이는 몸은 지금까지 아바타가 보던 쪽을 보고 있다 (@s = 플레이어; view/turn). 그 각도에서 돌기 시작한다
execute store result score @s pmYaw run data get entity @e[tag=rlk_av,limit=1] Rotation[0] 100
scoreboard players set @s pmYawS 0
scoreboard players set @s pmTurn 0
scoreboard players set @s pmLean 0
scoreboard players set @s pmYV 1
execute if score @s pmYaw matches 18000.. run scoreboard players remove @s pmYaw 36000
execute if score @s pmYaw matches ..-18001 run scoreboard players add @s pmYaw 36000
