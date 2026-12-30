# 패턴 51 시계 1바퀴: 48 ~ 55틱
execute if score #pt rdm matches 48 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~235.9 0 positioned ^ ^ ^2.95 positioned ~ 204.292 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 49 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~238.6 0 positioned ^ ^ ^2.95 positioned ~ 204.264 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/p3_lap1/k/50
execute if score #pt rdm matches 51 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~244.1 0 positioned ^ ^ ^2.95 positioned ~ 204.206 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_lap1/k/52
execute if score #pt rdm matches 53 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~249.5 0 positioned ^ ^ ^2.95 positioned ~ 204.145 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 54 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~252.3 0 positioned ^ ^ ^2.95 positioned ~ 204.113 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_lap1/k/55
