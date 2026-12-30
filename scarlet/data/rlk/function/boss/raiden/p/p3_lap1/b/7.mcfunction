# 패턴 51 시계 1바퀴: 56 ~ 63틱
execute if score #pt rdm matches 56 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~257.7 0 positioned ^ ^ ^2.95 positioned ~ 204.049 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 57 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~260.5 0 positioned ^ ^ ^2.95 positioned ~ 204.016 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 58 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~263.2 0 positioned ^ ^ ^2.95 positioned ~ 203.983 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 59 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~265.9 0 positioned ^ ^ ^2.95 positioned ~ 203.95 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 60 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~268.6 0 positioned ^ ^ ^2.95 positioned ~ 203.917 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_lap1/k/61
execute if score #pt rdm matches 62 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~274.1 0 positioned ^ ^ ^2.95 positioned ~ 203.85 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_lap1/k/63
