# 패턴 31 다섯 손으로 다섯 번: 40 ~ 47틱
execute if score #pt rdm matches 40 run scoreboard players set #left rdm 5
execute if score #pt rdm matches 46 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 46 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass/met/4
execute if score #pt rdm matches 40 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 46.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 40 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 41..44 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_pass/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_pass/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_pass/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_pass/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_pass/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_pass/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/p3_pass/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_pass/k/47
