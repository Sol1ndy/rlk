# 패턴 52 시계 2바퀴: 64 ~ 71틱
execute if score #pt rdm matches 69 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 69 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 69 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 69 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 69 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap2/met/1
execute if score #pt rdm matches 69 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 71 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~315 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute if score #pt rdm matches 64 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~297 0 positioned ^ ^ ^2.95 positioned ~ 203.582 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 65 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~300 0 positioned ^ ^ ^2.95 positioned ~ 203.55 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_lap2/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_lap2/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/p3_lap2/k/68
execute if score #pt rdm matches 69 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~312 0 positioned ^ ^ ^2.95 positioned ~ 203.432 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 70 run function rlk:boss/raiden/p/p3_lap2/k/70
execute if score #pt rdm matches 71 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~318 0 positioned ^ ^ ^2.95 positioned ~ 203.38 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
