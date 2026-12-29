# 패턴 46 엇박 두 번: 56 ~ 63틱
execute if score #pt rdm matches 62 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 62 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_b/met/4
execute if score #pt rdm matches 62 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute if score #pt rdm matches ..58 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..58 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 59..60 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_hide2_b/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_hide2_b/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_hide2_b/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/p3_hide2_b/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_hide2_b/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_hide2_b/k/62
execute if score #pt rdm matches 63 as @e[type=minecraft:text_display,tag=rlk_rd_t63] run data modify entity @s {} merge from entity @s data.a
