# 패턴 43 엇박 두 번 (이르게): 16틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t16] run data modify entity @s {} merge from entity @s data.a
function rlk:boss/raiden/ally/guard/al_b1
execute if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_a2,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run function rlk:boss/raiden/rig3/arm/t1s
function rlk:boss/raiden/rig3/volt/v_h/high
