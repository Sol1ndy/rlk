# 패턴 51 시계 1바퀴: 104 ~ 111틱
execute if score #pt rdm matches 108 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 108 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 108 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 108 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 108 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap1/met/4
execute if score #pt rdm matches 108 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 111 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~45 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute if score #pt rdm matches 104 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~28.6 0 positioned ^ ^ ^2.95 positioned ~ 203.286 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 105 run function rlk:boss/raiden/p/p3_lap1/k/105
execute at @s if score #pt rdm matches 106 run function rlk:boss/raiden/p/p3_lap1/k/106
execute at @s if score #pt rdm matches 107 run function rlk:boss/raiden/p/p3_lap1/k/107
execute if score #pt rdm matches 108 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~39.5 0 positioned ^ ^ ^2.95 positioned ~ 203.36 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 109 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~42.3 0 positioned ^ ^ ^2.95 positioned ~ 203.382 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 110 run function rlk:boss/raiden/p/p3_lap1/k/110
execute if score #pt rdm matches 111 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~47.7 0 positioned ^ ^ ^2.95 positioned ~ 203.429 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
