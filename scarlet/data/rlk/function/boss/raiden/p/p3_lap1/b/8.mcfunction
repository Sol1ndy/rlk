# 패턴 51 시계 1바퀴: 64 ~ 71틱
execute if score #pt rdm matches 67..69 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute if score #pt rdm matches 64 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~279.5 0 positioned ^ ^ ^2.95 positioned ~ 203.784 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 65 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~282.3 0 positioned ^ ^ ^2.95 positioned ~ 203.751 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_lap1/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_lap1/k/67
execute if score #pt rdm matches 68 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~290.5 0 positioned ^ ^ ^2.95 positioned ~ 203.655 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 69 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~293.2 0 positioned ^ ^ ^2.95 positioned ~ 203.624 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 70 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~295.9 0 positioned ^ ^ ^2.95 positioned ~ 203.594 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 71 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~298.6 0 positioned ^ ^ ^2.95 positioned ~ 203.565 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
