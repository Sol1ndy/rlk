# 패턴 52 시계 2바퀴: 72 ~ 79틱
execute if score #pt rdm matches 79 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 79 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 79 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 79 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 79 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap2/met/2
execute if score #pt rdm matches 79 run scoreboard players set #parF cb 0
execute if score #pt rdm matches ..73 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~315 0 positioned ^ ^ ^3.4 positioned ~ 203.405 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 21 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t2] ~ ~ ~ ~ ~
execute if score #pt rdm matches 72 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~321 0 positioned ^ ^ ^2.95 positioned ~ 203.356 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 73 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~324 0 positioned ^ ^ ^2.95 positioned ~ 203.334 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 74 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~327 0 positioned ^ ^ ^2.95 positioned ~ 203.313 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 75 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~330 0 positioned ^ ^ ^2.95 positioned ~ 203.294 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/p3_lap2/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/p3_lap2/k/77
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/p3_lap2/k/78
execute if score #pt rdm matches 79 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~342 0 positioned ^ ^ ^2.95 positioned ~ 203.234 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
