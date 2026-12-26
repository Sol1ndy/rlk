# 패턴 2 되돌려 베기: 40 ~ 47틱
execute if score #pt rdm matches 41 run scoreboard players set #left rdm 8
execute if score #pt rdm matches ..43 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 41..43 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 44.. run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/back/k/40
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/back/k/43
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/back/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/back/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/back/k/47
