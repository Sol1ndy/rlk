# 패턴 38 붙잡힌 칼: 1 ~ 7틱
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 4 at @s rotated as @s rotated ~ 0 positioned ^0.72 ^1.73 ^1.52 run function rlk:boss/raiden/fx/p/arc {r:5}
execute at @s if score #pt rdm matches 6 run function rlk:boss/raiden/p/p3_caught/k/6
