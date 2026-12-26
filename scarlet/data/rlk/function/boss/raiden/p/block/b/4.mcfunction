# 패턴 8 막고 한 번씩: 32 ~ 39틱
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 39 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/block/met/1
execute if score #pt rdm matches 39 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..36 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/block/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/block/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/block/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/block/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/block/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/block/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/block/k/39
