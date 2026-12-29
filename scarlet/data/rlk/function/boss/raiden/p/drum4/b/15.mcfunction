# 패턴 14 북 4: 120 ~ 127틱
execute if score #pt rdm matches 121 if function rlk:boss/raiden/p/drum4/r/1 run return 0
execute if score #pt rdm matches 121..125 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 120 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 121..125 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 126.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 120 run function rlk:boss/raiden/p/drum4/k/120
execute at @s if score #pt rdm matches 121 run function rlk:boss/raiden/p/drum4/k/121
execute at @s if score #pt rdm matches 122 run function rlk:boss/raiden/p/drum4/k/122
execute at @s if score #pt rdm matches 123 run function rlk:boss/raiden/p/drum4/k/123
execute if score #pt rdm matches 124 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 126 at @s rotated as @s rotated ~ 0 positioned ^2.79 ^2.83 ^1.91 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 127 run function rlk:boss/raiden/p/drum4/k/127
