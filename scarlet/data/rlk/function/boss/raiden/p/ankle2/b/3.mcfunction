# 패턴 62 발목 쓸기 (두 번): 24 ~ 31틱
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 30 if score #res rdm matches 4 run return run function rlk:boss/raiden/core/opn/ankle2
execute if score #pt rdm matches 30 if score #res rdm matches 5 run return run function rlk:boss/raiden/core/opn/ankle2_long
execute if score #pt rdm matches 24 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/ankle2/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/ankle2/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/ankle2/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/ankle2/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/ankle2/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/ankle2/k/31
