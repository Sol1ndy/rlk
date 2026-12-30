# 패턴 51 시계 1바퀴: 96 ~ 103틱
execute if score #pt rdm matches 97 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 97 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 97 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 97 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 97 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap1/met/3
execute if score #pt rdm matches 97 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 100..102 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~15 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 18 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/p3_lap1/k/96
execute if score #pt rdm matches 97 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~9.5 0 positioned ^ ^ ^2.95 positioned ~ 203.21 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 98 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~12.3 0 positioned ^ ^ ^2.95 positioned ~ 203.216 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/p3_lap1/k/99
execute if score #pt rdm matches 100 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~17.7 0 positioned ^ ^ ^2.95 positioned ~ 203.233 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 101 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~20.5 0 positioned ^ ^ ^2.95 positioned ~ 203.244 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 102 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~23.2 0 positioned ^ ^ ^2.95 positioned ~ 203.257 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 103 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~25.9 0 positioned ^ ^ ^2.95 positioned ~ 203.27 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
