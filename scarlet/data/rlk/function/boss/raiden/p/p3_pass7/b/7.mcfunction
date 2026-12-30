# 패턴 32 다섯 손으로 일곱 번: 56 ~ 63틱
execute if score #pt rdm matches 58 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 58 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/5
execute if score #pt rdm matches 60 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 58.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 56 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 60.. run function rlk:boss/raiden/core/rim/last
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a6] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_pass7/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_pass7/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_pass7/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_pass7/k/59
execute if score #pt rdm matches 60 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_pass7/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_pass7/k/63
