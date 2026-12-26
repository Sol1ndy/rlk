# 패턴 7 끌고 달려오기: 88 ~ 95틱
execute if score #pt rdm matches 95 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 95 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/drag/met/2
execute if score #pt rdm matches 95 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/drag
execute if score #pt rdm matches ..92 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/drag/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/drag/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/drag/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/drag/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/drag/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/drag/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/drag/k/94
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/drag/k/95
