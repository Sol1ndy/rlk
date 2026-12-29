# 패턴 14 북 4: 160 ~ 167틱
execute if score #pt rdm matches 161 if function rlk:boss/raiden/p/drum4/r/6 run return 0
execute if score #pt rdm matches 161..165 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 160 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 161..165 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 166.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 160 run function rlk:boss/raiden/p/drum4/k/160
execute at @s if score #pt rdm matches 163 run function rlk:boss/raiden/p/drum4/k/163
execute at @s if score #pt rdm matches 165 run function rlk:boss/raiden/p/drum4/k/165
execute at @s if score #pt rdm matches 166 run function rlk:boss/raiden/p/drum4/k/166
execute at @s if score #pt rdm matches 167 run function rlk:boss/raiden/p/drum4/k/167
