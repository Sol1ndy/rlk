# 패턴 15 북 5: 176 ~ 183틱
execute if score #pt rdm matches 176 if function rlk:boss/raiden/p/drum5/r/8 run return 0
function rlk:boss/raiden/p2/glide/hold
execute if score #pt rdm matches 176 as @e[type=minecraft:text_display,tag=rlk_rd_t176] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 179 run function rlk:boss/raiden/rig2/volt/v_g/off
