# 패턴 34 던지고 따라가기: 32 ~ 39틱
execute if score #pt rdm matches 33 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 33 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_throw/met/2
execute if score #pt rdm matches 33 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 38.. run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/p3_throw/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/p3_throw/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/p3_throw/k/34
execute if score #pt rdm matches 35 run function rlk:boss/raiden/rig3/volt/v_b/off
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_throw/k/39
