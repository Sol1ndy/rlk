# 패턴 52 시계 2바퀴: 56 ~ 63틱
execute if score #pt rdm matches 61.. at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_lap2/k/56
execute if score #pt rdm matches 57 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~276 0 positioned ^ ^ ^2.95 positioned ~ 203.827 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_lap2/k/58
execute if score #pt rdm matches 59 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~282 0 positioned ^ ^ ^2.95 positioned ~ 203.754 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/p3_lap2/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_lap2/k/61
execute if score #pt rdm matches 62 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~291 0 positioned ^ ^ ^2.95 positioned ~ 203.649 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 63 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~294 0 positioned ^ ^ ^2.95 positioned ~ 203.615 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
