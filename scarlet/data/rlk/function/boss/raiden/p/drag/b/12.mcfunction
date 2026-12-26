# 패턴 7 끌고 달려오기: 96 ~ 103틱
execute if score #pt rdm matches 96 as @e[type=minecraft:text_display,tag=rlk_rd_t96] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/drag/k/97
