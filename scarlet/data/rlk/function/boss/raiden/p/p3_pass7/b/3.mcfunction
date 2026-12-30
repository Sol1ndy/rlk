# 패턴 32 다섯 손으로 일곱 번: 24 ~ 31틱
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 30 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/2
execute if score #pt rdm matches 24 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 30.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 25..28 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 28.. if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a3] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/p3_pass7/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/p3_pass7/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_pass7/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_pass7/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_pass7/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_pass7/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_pass7/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_pass7/k/31
