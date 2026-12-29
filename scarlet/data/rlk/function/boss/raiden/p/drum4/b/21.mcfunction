# 패턴 14 북 4: 168 ~ 175틱
execute if score #pt rdm matches 171 if function rlk:boss/raiden/p/drum4/r/7 run return 0
execute if score #pt rdm matches ..170 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 171.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 168 run function rlk:boss/raiden/p/drum4/k/168
execute at @s if score #pt rdm matches 169 run function rlk:boss/raiden/p/drum4/k/169
execute at @s if score #pt rdm matches 170 run function rlk:boss/raiden/p/drum4/k/170
execute if score #pt rdm matches 171 as @e[type=minecraft:text_display,tag=rlk_rd_t171] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 174 run function rlk:boss/raiden/rig2/volt/v_g/off
