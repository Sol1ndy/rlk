# 패턴 15 북 5: 165틱
scoreboard players set #mbQkN mb 35
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -93
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t166] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t166] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t166] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t166] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t166] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t166] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t165] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.47 ^0.36 ^3.8 run function rlk:boss/raiden/fx/snd/zap
execute at @s rotated as @s rotated ~ 0 positioned ^-0.47 ^0.36 ^3.8 run function rlk:boss/raiden/fx/p/arc {r:7}
function rlk:boss/raiden/rig2/volt/v_g/low
