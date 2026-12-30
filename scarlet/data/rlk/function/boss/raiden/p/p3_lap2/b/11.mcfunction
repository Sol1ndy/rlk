# 패턴 52 시계 2바퀴: 88 ~ 95틱
execute if score #pt rdm matches 89 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 89 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 89 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 89 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 89 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap2/met/3
execute if score #pt rdm matches 89 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 91..93 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~15 0 positioned ^ ^ ^3.4 positioned ~ 203.224 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 18 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t1] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/p3_lap2/k/88
execute if score #pt rdm matches 89 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~12 0 positioned ^ ^ ^2.95 positioned ~ 203.215 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/p3_lap2/k/90
execute if score #pt rdm matches 91 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~18 0 positioned ^ ^ ^2.95 positioned ~ 203.234 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 92 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~21 0 positioned ^ ^ ^2.95 positioned ~ 203.246 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 93 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~24 0 positioned ^ ^ ^2.95 positioned ~ 203.261 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 94 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~27 0 positioned ^ ^ ^2.95 positioned ~ 203.276 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 95 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~30 0 positioned ^ ^ ^2.95 positioned ~ 203.294 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
