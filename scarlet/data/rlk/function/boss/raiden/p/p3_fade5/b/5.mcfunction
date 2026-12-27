# 패턴 55 사라지는 박자 5: 40 ~ 47틱
execute if score #pt rdm matches 45 run scoreboard players set #left rdm 11
execute if score #pt rdm matches ..43 run function rlk:mboss/mv/turn {max:6}
execute if score #pt rdm matches 44.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 45.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches ..41 run function rlk:boss/raiden/fade/free
execute if score #pt rdm matches 44 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_fade5/k/47
