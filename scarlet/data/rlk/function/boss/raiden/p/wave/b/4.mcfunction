# 패턴 8 바닥을 달리는 번개: 32 ~ 39틱
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/wave/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/wave/k/33
execute if score #pt rdm matches 34 as @e[type=minecraft:text_display,tag=rlk_rd_t34] run data modify entity @s {} merge from entity @s data.a
