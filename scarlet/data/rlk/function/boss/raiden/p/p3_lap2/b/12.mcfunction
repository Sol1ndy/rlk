# 패턴 52 시계 2바퀴: 96 ~ 103틱
execute if score #pt rdm matches 99 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 99 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 99 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 99 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 99 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap2/met/4
execute if score #pt rdm matches 99 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 101.. at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~45 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/p3_lap2/k/96
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/p3_lap2/k/97
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/p3_lap2/k/98
execute if score #pt rdm matches 99 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~42 0 positioned ^ ^ ^2.95 positioned ~ 203.38 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 100 run function rlk:boss/raiden/p/p3_lap2/k/100
execute if score #pt rdm matches 101 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~48 0 positioned ^ ^ ^2.95 positioned ~ 203.432 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 102 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~51 0 positioned ^ ^ ^2.95 positioned ~ 203.459 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 103 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~54 0 positioned ^ ^ ^2.95 positioned ~ 203.489 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
