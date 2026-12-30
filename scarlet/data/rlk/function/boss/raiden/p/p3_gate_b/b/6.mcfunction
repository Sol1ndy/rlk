# 패턴 49 소용돌이로 던진 칼 (반대로): 48 ~ 55틱
execute if score #pt rdm matches 54 run scoreboard players set #left rdm 9
execute if score #pt rdm matches 54.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 52.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..50 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g3] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_gate_b/k/48
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/p3_gate_b/k/51
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_gate_b/k/53
execute if score #pt rdm matches 55 run function rlk:boss/raiden/rig3/volt/v_h/high
