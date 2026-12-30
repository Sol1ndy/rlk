# 패턴 52 시계 2바퀴: 80 ~ 87틱
execute if score #pt rdm matches 81..83 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~345 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 18 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/p3_lap2/k/80
execute if score #pt rdm matches 81 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~348 0 positioned ^ ^ ^2.95 positioned ~ 203.215 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 82 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~351 0 positioned ^ ^ ^2.95 positioned ~ 203.209 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 83 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~354 0 positioned ^ ^ ^2.95 positioned ~ 203.204 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 84 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~357 0 positioned ^ ^ ^2.95 positioned ~ 203.201 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 85 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~0 0 positioned ^ ^ ^2.95 positioned ~ 203.2 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/p3_lap2/k/86
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/p3_lap2/k/87
