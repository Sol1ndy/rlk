# 패턴 2 되돌려 베기: 88 ~ 95틱
execute if score #pt rdm matches 93 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 93 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/back/met/4
execute if score #pt rdm matches 93 if score #res rdm matches 3 if score #pf rdm matches 4.. run return run function rlk:boss/raiden/core/opn/back
execute if score #pt rdm matches 93 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/flinch
execute if score #pt rdm matches ..90 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/back/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/back/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/back/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/back/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/back/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/back/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/back/k/94
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/back/k/95
