# 패턴 15 북 5: 144 ~ 151틱
execute if score #pt rdm matches 144 if function rlk:boss/raiden/p/drum5/r/5 run return 0
execute if score #pt rdm matches ..149 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..149 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 150.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 148 at @s rotated as @s rotated ~ 0 positioned ^2.52 ^2.43 ^2.04 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 149 run function rlk:boss/raiden/p/drum5/k/149
execute at @s if score #pt rdm matches 150 run function rlk:boss/raiden/p/drum5/k/150
execute at @s if score #pt rdm matches 151 run function rlk:boss/raiden/p/drum5/k/151
