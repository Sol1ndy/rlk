# 패턴 13 북 3: 104 ~ 111틱
execute if score #pt rdm matches 109 if function rlk:boss/raiden/p/drum3/r/5 run return 0
execute if score #pt rdm matches ..108 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 109.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 104 run function rlk:boss/raiden/p/drum3/k/104
execute at @s if score #pt rdm matches 105 run function rlk:boss/raiden/p/drum3/k/105
execute at @s if score #pt rdm matches 106 run function rlk:boss/raiden/p/drum3/k/106
execute at @s if score #pt rdm matches 107 run function rlk:boss/raiden/p/drum3/k/107
execute at @s if score #pt rdm matches 108 run function rlk:boss/raiden/p/drum3/k/108
execute if score #pt rdm matches 109 as @e[type=minecraft:text_display,tag=rlk_rd_t109] run data modify entity @s {} merge from entity @s data.a
