# 패턴 6 발목 베기: 40 ~ 47틱
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/ankle1/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/ankle1/k/41
execute if score #pt rdm matches 42 as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
