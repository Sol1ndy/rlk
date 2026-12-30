# 패턴 51 시계 1바퀴: 24 ~ 31틱
execute if score #pt rdm matches 24 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~170.5 0 positioned ^ ^ ^2.95 positioned ~ 204.59 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 25 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~173.2 0 positioned ^ ^ ^2.95 positioned ~ 204.595 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 26 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~175.9 0 positioned ^ ^ ^2.95 positioned ~ 204.598 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 27 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~178.6 0 positioned ^ ^ ^2.95 positioned ~ 204.6 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_lap1/k/28
execute if score #pt rdm matches 29 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~184.1 0 positioned ^ ^ ^2.95 positioned ~ 204.598 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_lap1/k/30
execute if score #pt rdm matches 31 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~189.5 0 positioned ^ ^ ^2.95 positioned ~ 204.59 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
