# 패턴 1 큰 걸음 베기: 56 ~ 63틱
execute if score #pt rdm matches 57 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..57 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 57 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 58..62 run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 56 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/step/k/57
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/step/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/step/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/step/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/step/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/step/k/63
