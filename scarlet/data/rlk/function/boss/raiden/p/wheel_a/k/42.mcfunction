# 패턴 4 물레: 42틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.15 ^0 ^1.51 positioned ~ 201 ~ rotated ~166 ~ run function rlk:boss/raiden/fx/p/scrape
