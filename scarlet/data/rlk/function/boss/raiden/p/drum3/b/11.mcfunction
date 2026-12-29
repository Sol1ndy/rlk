# 패턴 13 북 3: 88 ~ 95틱
execute if score #pt rdm matches 89 if function rlk:boss/raiden/p/drum3/r/3 run return 0
execute if score #pt rdm matches 89..93 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 88 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 89..93 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 94.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/drum3/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/drum3/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/drum3/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/drum3/k/91
execute if score #pt rdm matches 92 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 94 at @s rotated as @s rotated ~ 0 positioned ^-3.31 ^2.93 ^2.94 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/drum3/k/95
