# 패턴 36 엇박 (이르게): 40 ~ 47틱
execute if score #pt rdm matches 44 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 44 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide_a/met/3
execute if score #pt rdm matches 44 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute if score #pt rdm matches ..42 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_hide_a/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_hide_a/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_hide_a/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_hide_a/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_hide_a/k/44
execute if score #pt rdm matches 45 as @e[type=minecraft:text_display,tag=rlk_rd_t45] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 46 run function rlk:boss/raiden/rig3/volt/v_b/low
