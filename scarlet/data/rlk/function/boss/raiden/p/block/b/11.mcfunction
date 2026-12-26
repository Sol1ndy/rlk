# 패턴 8 막고 한 번씩: 88 ~ 95틱
execute if score #pt rdm matches 95 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 95 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/block/met/3
execute if score #pt rdm matches 95 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/block
execute if score #pt rdm matches ..92 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/block/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/block/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/block/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/block/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/block/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/block/k/94
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/block/k/95
