# 패턴 12 북 2: 80 ~ 87틱
execute if score #pt rdm matches 80 if function rlk:boss/raiden/p/drum2/r/1 run return 0
execute if score #pt rdm matches ..84 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..84 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 85.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/drum2/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/drum2/k/81
execute at @s if score #pt rdm matches 82 run function rlk:boss/raiden/p/drum2/k/82
execute if score #pt rdm matches 83 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 84 run function rlk:boss/raiden/rig2/volt/v_r/low
execute if score #pt rdm matches 85 at @s rotated as @s rotated ~ 0 positioned ^2.89 ^3.3 ^1.76 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/drum2/k/86
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/drum2/k/87
