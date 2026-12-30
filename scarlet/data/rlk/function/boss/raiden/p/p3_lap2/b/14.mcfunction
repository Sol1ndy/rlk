# 패턴 52 시계 2바퀴: 112 ~ 119틱
execute if score #pt rdm matches 119 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 119 if score #res rdm matches 2 unless score #parF cb matches 2.. run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 119 if score #res rdm matches 3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 119 if score #res rdm matches 5 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 119 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_lap2/met/6
execute if score #pt rdm matches 119 run scoreboard players set #parF cb 0
execute if score #pt rdm matches ..113 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~75 0 positioned ^ ^ ^3.4 positioned ~ 203.719 ~ facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 25 run tp @e[type=minecraft:item_display,tag=rlk_rd_arm_t3] ~ ~ ~ ~ ~
execute if score #pt rdm matches 112 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~81 0 positioned ^ ^ ^2.95 positioned ~ 203.79 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 113 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~84 0 positioned ^ ^ ^2.95 positioned ~ 203.827 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 114 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~87 0 positioned ^ ^ ^2.95 positioned ~ 203.863 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute if score #pt rdm matches 115 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~90 0 positioned ^ ^ ^2.95 positioned ~ 203.9 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
execute at @s if score #pt rdm matches 116 run function rlk:boss/raiden/p/p3_lap2/k/116
execute at @s if score #pt rdm matches 117 run function rlk:boss/raiden/p/p3_lap2/k/117
execute at @s if score #pt rdm matches 118 run function rlk:boss/raiden/p/p3_lap2/k/118
execute if score #pt rdm matches 119 at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~102 0 positioned ^ ^ ^2.95 positioned ~ 204.046 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
