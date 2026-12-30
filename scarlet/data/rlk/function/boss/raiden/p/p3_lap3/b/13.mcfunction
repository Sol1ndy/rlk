# 패턴 53 시계 3바퀴: 104 ~ 108틱
execute if score #pt rdm matches 108 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 108 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 108 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 108 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 108 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap3/met/6
execute if score #pt rdm matches 108 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 104 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~91.7 0 positioned ^ ^ ^2.95 positioned ~ 203.92 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 105 run function rlk:boss/raiden/p/p3_lap3/k/105
execute at @s if score #pt rdm matches 106 run function rlk:boss/raiden/p/p3_lap3/k/106
execute at @s if score #pt rdm matches 107 run function rlk:boss/raiden/p/p3_lap3/k/107
execute at @s if score #pt rdm matches 108 run function rlk:boss/raiden/p/p3_lap3/k/108
