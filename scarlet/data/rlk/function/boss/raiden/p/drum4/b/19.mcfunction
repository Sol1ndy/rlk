# 패턴 14 북 4: 152 ~ 159틱
execute if score #pt rdm matches 153 if function rlk:boss/raiden/p/drum4/r/6 run return 0
execute if score #pt rdm matches 153.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 152 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 153.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 152 run function rlk:boss/raiden/p/drum4/k/152
execute if score #pt rdm matches 154 run function rlk:boss/raiden/rig2/volt/v_g/low
execute at @s if score #pt rdm matches 157 run function rlk:boss/raiden/p/drum4/k/157
execute at @s if score #pt rdm matches 159 run function rlk:boss/raiden/p/drum4/k/159
