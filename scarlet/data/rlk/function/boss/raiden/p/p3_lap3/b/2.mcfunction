# 패턴 53 시계 3바퀴: 16 ~ 23틱
execute if score #pt rdm matches 16 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~158.3 0 positioned ^ ^ ^2.95 positioned ~ 204.551 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_lap3/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_lap3/k/18
execute if score #pt rdm matches 19 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~168.3 0 positioned ^ ^ ^2.95 positioned ~ 204.586 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/p3_lap3/k/20
execute if score #pt rdm matches 21 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~175 0 positioned ^ ^ ^2.95 positioned ~ 204.597 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 22 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~178.3 0 positioned ^ ^ ^2.95 positioned ~ 204.6 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 23 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~181.7 0 positioned ^ ^ ^2.95 positioned ~ 204.6 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
