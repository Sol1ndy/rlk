# 패턴 51 사라지는 박자 1: 1 ~ 7틱
execute if score #pt rdm matches 6 run scoreboard players set #left rdm 14
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 6.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 4 at @s rotated as @s rotated ~ 0 positioned ^0 ^1.5 ^0.52 run function rlk:boss/raiden/fx/p3/pass
execute if score #pt rdm matches 5 run function rlk:boss/raiden/core/dist
