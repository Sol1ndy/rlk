# 패턴 43 엇박 두 번 (이르게): 40 ~ 47틱
execute if score #pt rdm matches 44 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 44 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_a/met/3
execute if score #pt rdm matches 46 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 44.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..42 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 46.. run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_hide2_a/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_hide2_a/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_hide2_a/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_hide2_a/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_hide2_a/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_hide2_a/k/45
execute if score #pt rdm matches 46 run function rlk:boss/raiden/rig3/volt/v_b/low
