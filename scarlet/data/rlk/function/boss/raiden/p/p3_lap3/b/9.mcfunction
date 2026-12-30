# 패턴 53 시계 3바퀴: 72 ~ 79틱
execute if score #pt rdm matches 72 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 72 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 72 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 72 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 72 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap3/met/2
execute if score #pt rdm matches 72 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 73..75 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~345 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 18 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/p3_lap3/k/72
execute if score #pt rdm matches 73 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~348.3 0 positioned ^ ^ ^2.95 positioned ~ 203.214 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 74 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~351.7 0 positioned ^ ^ ^2.95 positioned ~ 203.207 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 75 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~355 0 positioned ^ ^ ^2.95 positioned ~ 203.203 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 76 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~358.3 0 positioned ^ ^ ^2.95 positioned ~ 203.2 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 77 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~1.7 0 positioned ^ ^ ^2.95 positioned ~ 203.2 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/p3_lap3/k/78
execute at @s if score #pt rdm matches 79 run function rlk:boss/raiden/p/p3_lap3/k/79
