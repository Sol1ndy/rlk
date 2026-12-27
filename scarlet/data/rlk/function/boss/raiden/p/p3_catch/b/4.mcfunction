# 패턴 37 칼 잡는 손: 32 ~ 39틱
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 39 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_catch/met/1
execute if score #pt rdm matches ..33 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..33 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 34..37 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/p3_catch/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/p3_catch/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/p3_catch/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_catch/k/38
