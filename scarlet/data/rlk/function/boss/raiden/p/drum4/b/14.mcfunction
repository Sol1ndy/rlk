# 패턴 14 북 4: 112 ~ 119틱
execute if score #pt rdm matches ..116 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..116 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 117.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 113..118 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute if score #pt rdm matches 112 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run function rlk:boss/raiden/fx/p2/thread
execute if score #pt rdm matches 114 run function rlk:boss/raiden/rig2/volt/v_l/off
execute at @s if score #pt rdm matches 118 run function rlk:boss/raiden/p/drum4/k/118
execute at @s if score #pt rdm matches 119 run function rlk:boss/raiden/p/drum4/k/119
