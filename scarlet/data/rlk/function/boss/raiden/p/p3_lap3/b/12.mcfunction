# 패턴 53 시계 3바퀴: 96 ~ 103틱
execute if score #pt rdm matches 99 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 99 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 99 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 99 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 99 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap3/met/5
execute if score #pt rdm matches 99 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 100..102 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~75 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/p3_lap3/k/96
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/p3_lap3/k/97
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/p3_lap3/k/98
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/p3_lap3/k/99
execute if score #pt rdm matches 100 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~78.3 0 positioned ^ ^ ^2.95 positioned ~ 203.758 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 101 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~81.7 0 positioned ^ ^ ^2.95 positioned ~ 203.799 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 102 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~85 0 positioned ^ ^ ^2.95 positioned ~ 203.839 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 103 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~88.3 0 positioned ^ ^ ^2.95 positioned ~ 203.88 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
