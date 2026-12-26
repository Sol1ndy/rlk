# 패턴 15 북 5: 112 ~ 119틱
execute if score #pt rdm matches 115 if function rlk:boss/raiden/p/drum5/r/6 run return 0
execute if score #pt rdm matches 115..116 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..114 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 115..116 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 117.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 112 run function rlk:boss/raiden/p/drum5/k/112
execute at @s if score #pt rdm matches 113 run function rlk:boss/raiden/p/drum5/k/113
execute at @s if score #pt rdm matches 114 run function rlk:boss/raiden/p/drum5/k/114
execute at @s if score #pt rdm matches 115 run function rlk:boss/raiden/p/drum5/k/115
execute at @s if score #pt rdm matches 116 run function rlk:boss/raiden/p/drum5/k/116
execute at @s if score #pt rdm matches 117 run function rlk:boss/raiden/p/drum5/k/117
execute at @s if score #pt rdm matches 118 run function rlk:boss/raiden/p/drum5/k/118
execute at @s if score #pt rdm matches 119 run function rlk:boss/raiden/p/drum5/k/119
