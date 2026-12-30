# 패턴 33 칼과 빈손: 8 ~ 15틱
execute if score #pt rdm matches 11 run scoreboard players set #left rdm 5
execute if score #pt rdm matches ..11 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 11 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 12.. run function rlk:boss/raiden/core/rim/lunge
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a1] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/p3_empty/k/8
execute at @s if score #pt rdm matches 9 run function rlk:boss/raiden/p/p3_empty/k/9
execute if score #pt rdm matches 10 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 12 run function rlk:boss/raiden/p/p3_empty/k/12
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/p3_empty/k/13
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/p3_empty/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/p3_empty/k/15
