# 패턴 14 북 4: 120 ~ 127틱
execute if score #pt rdm matches 120 if function rlk:boss/raiden/p/drum4/r/3 run return 0
execute if score #pt rdm matches ..126 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..126 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 127 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 121 run function rlk:boss/raiden/rig2/volt/v_g/low
execute at @s if score #pt rdm matches 124 run function rlk:boss/raiden/p/drum4/k/124
execute at @s if score #pt rdm matches 127 run function rlk:boss/raiden/p/drum4/k/127
