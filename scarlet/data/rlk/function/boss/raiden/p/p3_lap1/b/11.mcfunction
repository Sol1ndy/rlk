# 패턴 51 시계 1바퀴: 88 ~ 95틱
execute if score #pt rdm matches 89..91 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~345 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 18 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/p3_lap1/k/88
execute if score #pt rdm matches 89 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~347.7 0 positioned ^ ^ ^2.95 positioned ~ 203.216 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 90 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~350.5 0 positioned ^ ^ ^2.95 positioned ~ 203.21 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 91 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~353.2 0 positioned ^ ^ ^2.95 positioned ~ 203.205 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 92 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~355.9 0 positioned ^ ^ ^2.95 positioned ~ 203.202 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 93 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~358.6 0 positioned ^ ^ ^2.95 positioned ~ 203.2 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/p3_lap1/k/94
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/p3_lap1/k/95
