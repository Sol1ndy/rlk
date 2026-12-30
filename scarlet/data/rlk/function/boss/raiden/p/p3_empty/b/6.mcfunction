# 패턴 33 칼과 빈손: 48 ~ 55틱
execute if score #pt rdm matches ..51 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 52..54 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_empty/k/48
execute if score #pt rdm matches 54 at @s rotated as @s rotated ~ 0 positioned ^-1.91 ^2.32 ^0.88 run function rlk:boss/raiden/fx/snd/p3/palm
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_empty/k/55
