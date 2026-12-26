# 패턴 7 번개 창 세 자루, 파고들기: 48 ~ 55틱
execute if score #pt rdm matches 48 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 53 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 53 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cast/met/1
execute if score #pt rdm matches 53 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/cast
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/cast/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/cast/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/cast/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/cast/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/cast/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/cast/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/cast/k/54
