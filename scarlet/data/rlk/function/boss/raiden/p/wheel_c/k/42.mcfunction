# 패턴 43 물레 (셋째 뒤에 쉼): 42틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
