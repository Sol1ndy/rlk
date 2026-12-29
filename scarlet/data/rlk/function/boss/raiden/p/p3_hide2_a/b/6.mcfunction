# 패턴 43 엇박 두 번 (이르게): 48 ~ 55틱
execute if score #pt rdm matches 53 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 53 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_a/met/4
execute if score #pt rdm matches 53 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute if score #pt rdm matches ..49 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..49 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 50..51 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_hide2_a/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_hide2_a/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/p3_hide2_a/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/p3_hide2_a/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_hide2_a/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_hide2_a/k/53
execute if score #pt rdm matches 54 as @e[type=minecraft:text_display,tag=rlk_rd_t54] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 55 run function rlk:boss/raiden/rig3/volt/v_b/low
