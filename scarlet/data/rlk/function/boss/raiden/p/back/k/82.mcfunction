# 패턴 2 되돌려 베기: 82틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t82] run data modify entity @s {} merge from entity @s data.a
