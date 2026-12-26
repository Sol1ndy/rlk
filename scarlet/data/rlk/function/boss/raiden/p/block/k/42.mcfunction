# 패턴 8 막고 한 번씩: 42틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #bh rdm 0
