# 패턴 33 칼과 빈손: 16 ~ 23틱
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 17 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_empty/met/1
execute if score #pt rdm matches 19 run scoreboard players set #left rdm 10
execute if score #pt rdm matches 17.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 19.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches ..21 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a1] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_empty/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_empty/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_empty/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_empty/k/19
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/p3_empty/k/22
