# 패턴 51 시계 1바퀴: 120 ~ 127틱
execute if score #pt rdm matches 122..124 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~75 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute if score #pt rdm matches 120 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~72.3 0 positioned ^ ^ ^2.95 positioned ~ 203.687 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 121 run function rlk:boss/raiden/p/p3_lap1/k/121
execute if score #pt rdm matches 122 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~77.7 0 positioned ^ ^ ^2.95 positioned ~ 203.751 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 123 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~80.5 0 positioned ^ ^ ^2.95 positioned ~ 203.784 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 124 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~83.2 0 positioned ^ ^ ^2.95 positioned ~ 203.817 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 125 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~85.9 0 positioned ^ ^ ^2.95 positioned ~ 203.85 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 126 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~88.6 0 positioned ^ ^ ^2.95 positioned ~ 203.883 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 127 run function rlk:boss/raiden/p/p3_lap1/k/127
