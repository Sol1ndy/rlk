# 패턴 5 쓰러지는 창: 64 ~ 71틱
execute if score #pt rdm matches 67 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 67 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/fall/met/1
execute if score #pt rdm matches 67 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/fall
execute if score #pt rdm matches 64 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/fall/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/fall/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/fall/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/fall/k/67
