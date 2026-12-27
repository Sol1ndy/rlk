# 패턴 42 엇박 (늦게): 56 ~ 63틱
execute if score #pt rdm matches 59 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 59 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide_c/met/3
execute if score #pt rdm matches 59 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute if score #pt rdm matches ..57 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_hide_c/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_hide_c/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_hide_c/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_hide_c/k/59
execute if score #pt rdm matches 60 as @e[type=minecraft:text_display,tag=rlk_rd_t60] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_hide_c/k/61
