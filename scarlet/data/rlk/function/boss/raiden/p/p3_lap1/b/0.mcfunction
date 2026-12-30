# 패턴 51 시계 1바퀴: 1 ~ 7틱
execute at @s if score #pt rdm matches 1 run function rlk:boss/raiden/p/p3_lap1/k/1
execute if score #pt rdm matches 2 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~110.5 0 positioned ^ ^ ^2.95 positioned ~ 204.145 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_lap1/k/3
execute if score #pt rdm matches 4 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~115.9 0 positioned ^ ^ ^2.95 positioned ~ 204.206 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 5 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~118.6 0 positioned ^ ^ ^2.95 positioned ~ 204.235 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 6 run function rlk:boss/raiden/p/p3_lap1/k/6
execute if score #pt rdm matches 7 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~124.1 0 positioned ^ ^ ^2.95 positioned ~ 204.292 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
