# 패턴 43 물레 (셋째 뒤에 쉼): 64 ~ 71틱
execute if score #pt rdm matches 67 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 67 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/wheel_c/met/3
execute if score #pt rdm matches 71 run scoreboard players set #left rdm 9
execute if score #pt rdm matches 67.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 64 run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 71 run function rlk:boss/raiden/core/go/in
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/wheel_c/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/wheel_c/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/wheel_c/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/wheel_c/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/wheel_c/k/68
execute at @s if score #pt rdm matches 69 run function rlk:boss/raiden/p/wheel_c/k/69
execute at @s if score #pt rdm matches 70 run function rlk:boss/raiden/p/wheel_c/k/70
