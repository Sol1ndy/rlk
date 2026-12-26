# 패턴 12 북 2: 55틱
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t56] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t56] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t56] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t56] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t56] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t56] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t55] run data modify entity @s {} merge from entity @s data.a
