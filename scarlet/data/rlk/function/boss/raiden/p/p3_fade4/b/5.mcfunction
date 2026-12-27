# 패턴 54 사라지는 박자 4: 40 ~ 47틱
execute if score #pt rdm matches 41 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 41..46 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches ..41 run function rlk:boss/raiden/fade/free
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_fade4/k/40
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_fade4/k/47
