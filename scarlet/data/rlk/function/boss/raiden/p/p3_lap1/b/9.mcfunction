# 패턴 51 시계 1바퀴: 72 ~ 79틱
execute if score #pt rdm matches 75 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 75 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 75 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 75 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 75 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap1/met/1
execute if score #pt rdm matches 75 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 78.. at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~315 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/p3_lap1/k/72
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/p3_lap1/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/p3_lap1/k/74
execute if score #pt rdm matches 75 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~309.5 0 positioned ^ ^ ^2.95 positioned ~ 203.454 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 76 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~312.3 0 positioned ^ ^ ^2.95 positioned ~ 203.429 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/p3_lap1/k/77
execute if score #pt rdm matches 78 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~317.7 0 positioned ^ ^ ^2.95 positioned ~ 203.382 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 79 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~320.5 0 positioned ^ ^ ^2.95 positioned ~ 203.36 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
