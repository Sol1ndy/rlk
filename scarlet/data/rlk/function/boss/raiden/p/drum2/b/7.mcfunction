# 패턴 12 북 2: 56 ~ 63틱
execute if score #pt rdm matches ..58 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..58 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 59.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/drum2/k/56
execute if score #pt rdm matches 57 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 58 run function rlk:boss/raiden/rig2/volt/v_r/low
execute if score #pt rdm matches 59 at @s rotated as @s rotated ~ 0 positioned ^2.89 ^3.3 ^1.76 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/drum2/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/drum2/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/drum2/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/drum2/k/63
