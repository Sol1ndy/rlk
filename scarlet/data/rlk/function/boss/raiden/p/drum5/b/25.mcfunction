# 패턴 15 북 5: 200 ~ 203틱
execute if score #pt rdm matches ..202 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..202 run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 202 run function rlk:boss/raiden/p/drum5/k/202
execute if score #pt rdm matches 203 run function rlk:boss/raiden/p2/end
