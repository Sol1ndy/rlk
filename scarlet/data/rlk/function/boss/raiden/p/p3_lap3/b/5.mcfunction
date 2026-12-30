# 패턴 53 시계 3바퀴: 40 ~ 47틱
execute if score #pt rdm matches 40 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~238.3 0 positioned ^ ^ ^2.95 positioned ~ 204.267 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 41 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~241.7 0 positioned ^ ^ ^2.95 positioned ~ 204.232 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_lap3/k/42
execute if score #pt rdm matches 43 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~248.3 0 positioned ^ ^ ^2.95 positioned ~ 204.158 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_lap3/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_lap3/k/45
execute if score #pt rdm matches 46 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~258.3 0 positioned ^ ^ ^2.95 positioned ~ 204.042 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_lap3/k/47
