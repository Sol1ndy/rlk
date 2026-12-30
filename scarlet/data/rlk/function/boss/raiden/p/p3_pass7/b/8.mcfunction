# 패턴 32 다섯 손으로 일곱 번: 64 ~ 71틱
execute if score #pt rdm matches 67 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 67 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/6
execute if score #pt rdm matches 69 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 67.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..65 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 69.. run function rlk:boss/raiden/core/rim/last
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a6] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/p3_pass7/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/p3_pass7/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_pass7/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_pass7/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/p3_pass7/k/68
execute if score #pt rdm matches 69 run function rlk:boss/raiden/rig3/volt/v_b/low
