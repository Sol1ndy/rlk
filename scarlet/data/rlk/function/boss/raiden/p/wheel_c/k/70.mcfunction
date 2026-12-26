# 패턴 43 물레 (셋째 뒤에 쉼): 70틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t70] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.15 ^0 ^1.71 positioned ~ 201 ~ rotated ~167 ~ run function rlk:boss/raiden/fx/p/scrape
