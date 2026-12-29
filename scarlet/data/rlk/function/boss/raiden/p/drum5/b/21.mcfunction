# 패턴 15 북 5: 168 ~ 175틱
execute if score #pt rdm matches 171 if function rlk:boss/raiden/p/drum5/r/7 run return 0
execute if score #pt rdm matches 171..172 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..170 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 171..172 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 173.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 168 run function rlk:boss/raiden/p/drum5/k/168
execute at @s if score #pt rdm matches 169 run function rlk:boss/raiden/p/drum5/k/169
execute at @s if score #pt rdm matches 170 run function rlk:boss/raiden/p/drum5/k/170
execute at @s if score #pt rdm matches 171 run function rlk:boss/raiden/p/drum5/k/171
execute at @s if score #pt rdm matches 172 run function rlk:boss/raiden/p/drum5/k/172
execute at @s if score #pt rdm matches 173 run function rlk:boss/raiden/p/drum5/k/173
execute at @s if score #pt rdm matches 174 run function rlk:boss/raiden/p/drum5/k/174
execute at @s if score #pt rdm matches 175 run function rlk:boss/raiden/p/drum5/k/175
