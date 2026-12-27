# 패턴 45 다섯 줄의 별: 16 ~ 23틱
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 17 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_star/met/1
execute if score #pt rdm matches 19.. run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_star/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_star/k/17
execute if score #pt rdm matches 19 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 22 run function rlk:boss/raiden/rig3/volt/v_h/high
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/p3_star/k/23
