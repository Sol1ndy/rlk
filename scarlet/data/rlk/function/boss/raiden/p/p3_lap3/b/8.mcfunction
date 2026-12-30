# 패턴 53 시계 3바퀴: 64 ~ 71틱
execute if score #pt rdm matches ..66 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~315 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute if score #pt rdm matches 64 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~318.3 0 positioned ^ ^ ^2.95 positioned ~ 203.377 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 65 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~321.7 0 positioned ^ ^ ^2.95 positioned ~ 203.351 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 66 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~325 0 positioned ^ ^ ^2.95 positioned ~ 203.327 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 67 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~328.3 0 positioned ^ ^ ^2.95 positioned ~ 203.304 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 68 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~331.7 0 positioned ^ ^ ^2.95 positioned ~ 203.284 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 69 run function rlk:boss/raiden/p/p3_lap3/k/69
execute at @s if score #pt rdm matches 70 run function rlk:boss/raiden/p/p3_lap3/k/70
execute at @s if score #pt rdm matches 71 run function rlk:boss/raiden/p/p3_lap3/k/71
