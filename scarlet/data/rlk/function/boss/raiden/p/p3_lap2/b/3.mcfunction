# 패턴 52 시계 2바퀴: 24 ~ 31틱
execute if score #pt rdm matches 24 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~177 0 positioned ^ ^ ^2.95 positioned ~ 204.599 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 25 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~180 0 positioned ^ ^ ^2.95 positioned ~ 204.6 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_lap2/k/26
execute if score #pt rdm matches 27 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~186 0 positioned ^ ^ ^2.95 positioned ~ 204.596 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_lap2/k/28
execute if score #pt rdm matches 29 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~192 0 positioned ^ ^ ^2.95 positioned ~ 204.585 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_lap2/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_lap2/k/31
