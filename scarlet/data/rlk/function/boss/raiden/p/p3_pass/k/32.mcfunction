# 패턴 31 다섯 손으로 다섯 번: 32틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t32] run data modify entity @s {} merge from entity @s data.a
