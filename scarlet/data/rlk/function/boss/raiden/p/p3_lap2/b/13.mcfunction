# 패턴 52 시계 2바퀴: 104 ~ 111틱
execute if score #pt rdm matches 109 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 109 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 109 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 109 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 109 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap2/met/5
execute if score #pt rdm matches 109 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 111 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~75 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute if score #pt rdm matches 104 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~57 0 positioned ^ ^ ^2.95 positioned ~ 203.519 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 105 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~60 0 positioned ^ ^ ^2.95 positioned ~ 203.55 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 106 run function rlk:boss/raiden/p/p3_lap2/k/106
execute at @s if score #pt rdm matches 107 run function rlk:boss/raiden/p/p3_lap2/k/107
execute at @s if score #pt rdm matches 108 run function rlk:boss/raiden/p/p3_lap2/k/108
execute if score #pt rdm matches 109 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~72 0 positioned ^ ^ ^2.95 positioned ~ 203.684 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 110 run function rlk:boss/raiden/p/p3_lap2/k/110
execute if score #pt rdm matches 111 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~78 0 positioned ^ ^ ^2.95 positioned ~ 203.754 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
