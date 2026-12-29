# 패턴 15 북 5: 128 ~ 135틱
execute if score #pt rdm matches ..130 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..130 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 131.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 128 run function rlk:boss/raiden/p/drum5/k/128
execute if score #pt rdm matches 129 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 131 at @s rotated as @s rotated ~ 0 positioned ^2.9 ^3 ^1.76 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 132 run function rlk:boss/raiden/p/drum5/k/132
execute at @s if score #pt rdm matches 133 run function rlk:boss/raiden/p/drum5/k/133
execute at @s if score #pt rdm matches 134 run function rlk:boss/raiden/p/drum5/k/134
execute at @s if score #pt rdm matches 135 run function rlk:boss/raiden/p/drum5/k/135
