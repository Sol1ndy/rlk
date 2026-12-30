# 패턴 53 시계 3바퀴: 48 ~ 55틱
execute if score #pt rdm matches 55 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute if score #pt rdm matches 48 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~265 0 positioned ^ ^ ^2.95 positioned ~ 203.961 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 49 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~268.3 0 positioned ^ ^ ^2.95 positioned ~ 203.92 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 50 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~271.7 0 positioned ^ ^ ^2.95 positioned ~ 203.88 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/p3_lap3/k/51
execute if score #pt rdm matches 52 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~278.3 0 positioned ^ ^ ^2.95 positioned ~ 203.799 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_lap3/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/p3_lap3/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_lap3/k/55
