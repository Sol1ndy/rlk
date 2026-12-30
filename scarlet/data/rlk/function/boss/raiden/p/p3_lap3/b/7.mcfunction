# 패턴 53 시계 3바퀴: 56 ~ 63틱
execute if score #pt rdm matches 63 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 63 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 63 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 63 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 63 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap3/met/1
execute if score #pt rdm matches 63 run scoreboard players set #parF cb 0
execute if score #pt rdm matches ..57 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~285 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_lap3/k/56
execute if score #pt rdm matches 57 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~295 0 positioned ^ ^ ^2.95 positioned ~ 203.604 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 58 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~298.3 0 positioned ^ ^ ^2.95 positioned ~ 203.568 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 59 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~301.7 0 positioned ^ ^ ^2.95 positioned ~ 203.533 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/p3_lap3/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_lap3/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_lap3/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_lap3/k/63
