# 패턴 15 북 5: 88 ~ 95틱
execute if score #pt rdm matches 94 if function rlk:boss/raiden/p/drum5/r/3 run return 0
execute if score #pt rdm matches 88 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 94.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 88 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 89..93 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 94.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 88 run function rlk:boss/raiden/rig2/volt/v_l/off
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/drum5/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/drum5/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/drum5/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/drum5/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/drum5/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/drum5/k/94
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/drum5/k/95
