# 패턴 14 북 4: 144 ~ 151틱
execute if score #pt rdm matches 146 if function rlk:boss/raiden/p/drum4/r/4 run return 0
execute if score #pt rdm matches 146..150 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..145 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 146..150 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 151 run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 144 run function rlk:boss/raiden/p/drum4/k/144
execute at @s if score #pt rdm matches 145 run function rlk:boss/raiden/p/drum4/k/145
execute at @s if score #pt rdm matches 146 run function rlk:boss/raiden/p/drum4/k/146
execute at @s if score #pt rdm matches 147 run function rlk:boss/raiden/p/drum4/k/147
execute at @s if score #pt rdm matches 148 run function rlk:boss/raiden/p/drum4/k/148
execute if score #pt rdm matches 149 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 151 at @s rotated as @s rotated ~ 0 positioned ^-3.31 ^2.83 ^2.94 run function rlk:boss/raiden/fx/snd/p2/swing_h
