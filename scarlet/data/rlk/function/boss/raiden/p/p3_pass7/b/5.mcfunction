# 패턴 32 다섯 손으로 일곱 번: 40 ~ 47틱
execute if score #pt rdm matches 40 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 40 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/3
execute if score #pt rdm matches 42 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..45 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 42..45 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 46.. run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches ..44 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a3] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_pass7/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_pass7/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_pass7/k/42
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_pass7/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_pass7/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/p3_pass7/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_pass7/k/47
