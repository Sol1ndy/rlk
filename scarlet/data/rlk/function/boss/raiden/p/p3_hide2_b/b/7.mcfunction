# 패턴 46 엇박 두 번: 56 ~ 63틱
execute if score #pt rdm matches 58 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 58 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_b/met/4
execute if score #pt rdm matches 58 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_hide2_b/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_hide2_b/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_hide2_b/k/58
execute if score #pt rdm matches 59 as @e[type=minecraft:text_display,tag=rlk_rd_t59] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 60 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_hide2_b/k/61
execute if score #pt rdm matches 63 run function rlk:boss/raiden/rig3/volt/v_b/off
