# 패턴 51 사라지는 박자 1: 40 ~ 47틱
execute if score #pt rdm matches 41 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..42 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 41..42 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 43..46 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_fade1/k/40
execute if score #pt rdm matches 41 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_fade1/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_fade1/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_fade1/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/p3_fade1/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_fade1/k/47
