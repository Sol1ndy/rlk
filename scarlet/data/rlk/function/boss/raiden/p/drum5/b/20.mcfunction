# 패턴 15 북 5: 160 ~ 167틱
execute if score #pt rdm matches 160 if function rlk:boss/raiden/p/drum5/r/5 run return 0
execute if score #pt rdm matches 166 if function rlk:boss/raiden/p/drum5/r/6 run return 0
execute if score #pt rdm matches ..162 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 166.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..162 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 163..165 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 166.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 160 run function rlk:boss/raiden/rig2/volt/v_r/low
execute at @s if score #pt rdm matches 161 run function rlk:boss/raiden/p/drum5/k/161
execute at @s if score #pt rdm matches 162 run function rlk:boss/raiden/p/drum5/k/162
execute at @s if score #pt rdm matches 163 run function rlk:boss/raiden/p/drum5/k/163
execute at @s if score #pt rdm matches 164 run function rlk:boss/raiden/p/drum5/k/164
execute at @s if score #pt rdm matches 165 run function rlk:boss/raiden/p/drum5/k/165
execute at @s if score #pt rdm matches 166 run function rlk:boss/raiden/p/drum5/k/166
execute at @s if score #pt rdm matches 167 run function rlk:boss/raiden/p/drum5/k/167
