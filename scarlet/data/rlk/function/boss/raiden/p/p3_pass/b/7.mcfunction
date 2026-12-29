# 패턴 31 다섯 손으로 다섯 번: 56 ~ 63틱
execute if score #pt rdm matches 61 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 61 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass/met/5
execute if score #pt rdm matches 61 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/pass
execute if score #pt rdm matches ..57 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..57 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 58..59 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_pass/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/p3_pass/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/p3_pass/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/p3_pass/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/p3_pass/k/61
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_pass/k/63
