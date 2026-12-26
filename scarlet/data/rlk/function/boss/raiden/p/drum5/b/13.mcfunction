# 패턴 15 북 5: 104 ~ 111틱
execute if score #pt rdm matches 109 if function rlk:boss/raiden/p/drum5/r/5 run return 0
execute if score #pt rdm matches ..105 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 109.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..105 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 106..108 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 109.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches ..107 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute if score #pt rdm matches 104 run function rlk:boss/raiden/rig2/volt/v_l/low
execute if score #pt rdm matches 105 run function rlk:boss/raiden/rig2/volt/v_r/off
execute at @s if score #pt rdm matches 107 run function rlk:boss/raiden/p/drum5/k/107
execute at @s if score #pt rdm matches 108 run function rlk:boss/raiden/p/drum5/k/108
execute if score #pt rdm matches 109 run function rlk:boss/raiden/rig2/volt/v_r/low
execute at @s if score #pt rdm matches 110 run function rlk:boss/raiden/p/drum5/k/110
execute at @s if score #pt rdm matches 111 run function rlk:boss/raiden/p/drum5/k/111
