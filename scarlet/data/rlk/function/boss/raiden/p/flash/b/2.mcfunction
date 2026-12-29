# 패턴 4 파고들어 세 번, 옆에서 한 번: 16 ~ 23틱
execute if score #pt rdm matches 16 run scoreboard players set #left rdm 7
execute if score #pt rdm matches ..20 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 21..22 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/flash/k/16
execute if score #pt rdm matches 17 as @e[type=minecraft:text_display,tag=rlk_rd_t17] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/flash/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/flash/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/flash/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/flash/k/23
