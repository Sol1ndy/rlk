# 패턴 42 물레 (다섯 번): 48 ~ 55틱
execute if score #pt rdm matches 53 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 53 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/wheel_b/met/2
execute if score #pt rdm matches 53.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..50 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/wheel_b/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/wheel_b/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/wheel_b/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/wheel_b/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/wheel_b/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/wheel_b/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/wheel_b/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/wheel_b/k/55
