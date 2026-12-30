# 패턴 53 시계 3바퀴: 88 ~ 95틱
execute if score #pt rdm matches 90 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 90 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 90 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 90 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 90 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap3/met/4
execute if score #pt rdm matches 90 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 91..93 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~45 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/p3_lap3/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/p3_lap3/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/p3_lap3/k/90
execute if score #pt rdm matches 91 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~48.3 0 positioned ^ ^ ^2.95 positioned ~ 203.435 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 92 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~51.7 0 positioned ^ ^ ^2.95 positioned ~ 203.466 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 93 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~55 0 positioned ^ ^ ^2.95 positioned ~ 203.498 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 94 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~58.3 0 positioned ^ ^ ^2.95 positioned ~ 203.533 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 95 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~61.7 0 positioned ^ ^ ^2.95 positioned ~ 203.568 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
