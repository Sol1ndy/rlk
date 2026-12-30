# 패턴 51 시계 1바퀴: 128 ~ 132틱
execute if score #pt rdm matches 130 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 130 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 130 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 130 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 130 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap1/met/6
execute if score #pt rdm matches 130 run scoreboard players set #parF cb 0
execute at @s if score #pt rdm matches 128 run function rlk:boss/raiden/p/p3_lap1/k/128
execute at @s if score #pt rdm matches 129 run function rlk:boss/raiden/p/p3_lap1/k/129
execute if score #pt rdm matches 130 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~99.5 0 positioned ^ ^ ^2.95 positioned ~ 204.016 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 131 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~102.3 0 positioned ^ ^ ^2.95 positioned ~ 204.049 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 132 run function rlk:boss/raiden/p/p3_lap1/k/132
