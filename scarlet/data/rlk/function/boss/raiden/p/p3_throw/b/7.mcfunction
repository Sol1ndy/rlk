# 패턴 34 던지고 따라가기: 56 ~ 63틱
execute if score #pt rdm matches 63 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 63 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_throw/met/4
execute if score #pt rdm matches 63 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/throw
execute if score #pt rdm matches ..57 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 58..61 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches ..57 run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_throw/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_throw/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/p3_throw/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_throw/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_throw/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_throw/k/63
