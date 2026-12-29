# 패턴 15 북 5: 145틱
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t146] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t146] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t146] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t146] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t146] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t146] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t145] run data modify entity @s {} merge from entity @s data.a
