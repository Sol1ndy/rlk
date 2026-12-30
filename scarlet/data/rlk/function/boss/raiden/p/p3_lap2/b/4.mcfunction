# 패턴 52 시계 2바퀴: 32 ~ 39틱
execute if score #pt rdm matches 32 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~201 0 positioned ^ ^ ^2.95 positioned ~ 204.554 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 33 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~204 0 positioned ^ ^ ^2.95 positioned ~ 204.539 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 34 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~207 0 positioned ^ ^ ^2.95 positioned ~ 204.524 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 35 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~210 0 positioned ^ ^ ^2.95 positioned ~ 204.506 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/p3_lap2/k/36
execute if score #pt rdm matches 37 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~216 0 positioned ^ ^ ^2.95 positioned ~ 204.466 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_lap2/k/38
execute if score #pt rdm matches 39 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~222 0 positioned ^ ^ ^2.95 positioned ~ 204.42 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
