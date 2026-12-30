# 패턴 51 시계 1바퀴: 80 ~ 87틱
execute if score #pt rdm matches 86 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 86 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 86 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 86 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 86 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap1/met/2
execute if score #pt rdm matches 86 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 80 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~315 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute if score #pt rdm matches 80 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~323.2 0 positioned ^ ^ ^2.95 positioned ~ 203.34 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 81 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~325.9 0 positioned ^ ^ ^2.95 positioned ~ 203.32 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 82 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~328.6 0 positioned ^ ^ ^2.95 positioned ~ 203.302 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 83 run function rlk:boss/raiden/p/p3_lap1/k/83
execute at @s if score #pt rdm matches 84 run function rlk:boss/raiden/p/p3_lap1/k/84
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/p3_lap1/k/85
execute if score #pt rdm matches 86 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~339.5 0 positioned ^ ^ ^2.95 positioned ~ 203.244 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 87 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~342.3 0 positioned ^ ^ ^2.95 positioned ~ 203.233 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
