# 패턴 15 북 5: 72 ~ 79틱
execute if score #pt rdm matches 75 if function rlk:boss/raiden/p/drum5/r/1 run return 0
execute if score #pt rdm matches 75.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..74 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 75.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/drum5/k/72
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/drum5/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/drum5/k/74
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/drum5/k/75
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/drum5/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/drum5/k/77
execute if score #pt rdm matches 78 run function rlk:boss/raiden/rig2/volt/v_g/off
