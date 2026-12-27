# 패턴 52 사라지는 박자 2: 40 ~ 47틱
execute if score #pt rdm matches 41 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 41..46 run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_fade2/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_fade2/k/41
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_fade2/k/47
