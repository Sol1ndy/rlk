# 패턴 53 시계 3바퀴: 80 ~ 87틱
execute if score #pt rdm matches 81 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 81 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 81 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 81 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 81 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap3/met/3
execute if score #pt rdm matches 81 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 82..84 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~15 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 18 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/p3_lap3/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/p3_lap3/k/81
execute if score #pt rdm matches 82 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~18.3 0 positioned ^ ^ ^2.95 positioned ~ 203.236 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 83 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~21.7 0 positioned ^ ^ ^2.95 positioned ~ 203.249 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 84 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~25 0 positioned ^ ^ ^2.95 positioned ~ 203.266 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 85 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~28.3 0 positioned ^ ^ ^2.95 positioned ~ 203.284 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 86 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~31.7 0 positioned ^ ^ ^2.95 positioned ~ 203.304 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/p3_lap3/k/87
