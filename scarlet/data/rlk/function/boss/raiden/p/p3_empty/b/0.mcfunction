# 패턴 33 칼과 빈손: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:18}
function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 5.. if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a1] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_empty/k/3
execute at @s if score #pt rdm matches 4 run function rlk:boss/raiden/p/p3_empty/k/4
