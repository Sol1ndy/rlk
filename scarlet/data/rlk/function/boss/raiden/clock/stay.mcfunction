# 시계의 틱의 끝(@s = 몸): 플레이어가 가운데에서 0.5칸 밖이면 안쪽으로 민다. 빈틈 동안은 2칸
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
execute if entity @a[tag=rlk_mb_camh] run return 0
scoreboard players set #t2 rdm 500
execute if score #opn rdm matches 1.. run scoreboard players set #t2 rdm 2000
execute if score #opn rdm matches 1.. at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] if entity @e[tag=rlk_body,limit=1,distance=..2] run return 0
execute as @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] at @s unless entity @e[tag=rlk_body,limit=1,distance=..0.5] run function rlk:boss/raiden/clock/pull
