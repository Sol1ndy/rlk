# 패턴 7 번개 창 세 자루, 파고들기: 56 ~ 63틱
execute if score #pt rdm matches 57 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 62 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 62 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cast/met/1
execute if score #pt rdm matches 62 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/cast
execute if score #pt rdm matches 56 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 57..60 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 56 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/cast/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/cast/k/58
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/cast/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/cast/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/cast/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/cast/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/cast/k/63
