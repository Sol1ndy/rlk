# 패턴 47 엇박 두 번 (늦게): 56 ~ 63틱
execute if score #pt rdm matches 61 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 61 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_c/met/3
execute if score #pt rdm matches 63 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 61.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..59 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 63 run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_hide2_c/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_hide2_c/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_hide2_c/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_hide2_c/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/p3_hide2_c/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_hide2_c/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_hide2_c/k/62
execute if score #pt rdm matches 63 run function rlk:boss/raiden/rig3/volt/v_b/low
