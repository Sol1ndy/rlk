# 패턴 55 사라지는 박자 5: 48 ~ 55틱
execute if score #pt rdm matches 48 run scoreboard players set #wt rdm 6
execute if score #pt rdm matches ..51 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 52.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_fade5/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_fade5/k/49
execute if score #pt rdm matches 50 run function rlk:boss/raiden/fade/free
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_fade5/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_fade5/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/p3_fade5/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_fade5/k/55
