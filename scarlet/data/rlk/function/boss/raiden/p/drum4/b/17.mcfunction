# 패턴 14 북 4: 136 ~ 143틱
execute if score #pt rdm matches 136 if function rlk:boss/raiden/p/drum4/r/3 run return 0
execute if score #pt rdm matches ..140 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..140 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 141.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 138 run function rlk:boss/raiden/p/drum4/k/138
execute at @s if score #pt rdm matches 141 run function rlk:boss/raiden/p/drum4/k/141
execute at @s if score #pt rdm matches 142 run function rlk:boss/raiden/p/drum4/k/142
execute at @s if score #pt rdm matches 143 run function rlk:boss/raiden/p/drum4/k/143
