# 패턴 43 엇박 두 번 (이르게): 48 ~ 55틱
execute if score #pt rdm matches 49 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 49 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_a/met/4
execute if score #pt rdm matches 49 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_hide2_a/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_hide2_a/k/49
execute if score #pt rdm matches 50 as @e[type=minecraft:text_display,tag=rlk_rd_t50] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 51 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 54 run function rlk:boss/raiden/rig3/volt/v_b/off
