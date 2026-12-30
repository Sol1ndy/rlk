# 패턴 53 시계 3바퀴: 8 ~ 15틱
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/p3_lap3/k/8
execute at @s if score #pt rdm matches 9 run function rlk:boss/raiden/p/p3_lap3/k/9
execute if score #pt rdm matches 10 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~138.3 0 positioned ^ ^ ^2.95 positioned ~ 204.423 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 11 run function rlk:boss/raiden/p/p3_lap3/k/11
execute if score #pt rdm matches 12 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~145 0 positioned ^ ^ ^2.95 positioned ~ 204.473 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 13 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~148.3 0 positioned ^ ^ ^2.95 positioned ~ 204.496 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 14 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~151.7 0 positioned ^ ^ ^2.95 positioned ~ 204.516 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/p3_lap3/k/15
