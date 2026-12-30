# 패턴 52 시계 2바퀴: 1 ~ 7틱
execute at @s if score #pt rdm matches 1 run function rlk:boss/raiden/p/p3_lap2/k/1
execute if score #pt rdm matches 2 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~111 0 positioned ^ ^ ^2.95 positioned ~ 204.151 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_lap2/k/3
execute if score #pt rdm matches 4 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~117 0 positioned ^ ^ ^2.95 positioned ~ 204.218 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 5 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~120 0 positioned ^ ^ ^2.95 positioned ~ 204.25 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 6 run function rlk:boss/raiden/p/p3_lap2/k/6
execute if score #pt rdm matches 7 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~126 0 positioned ^ ^ ^2.95 positioned ~ 204.311 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
