# 패턴 15 북 5: 120 ~ 127틱
execute if score #pt rdm matches 120 if function rlk:boss/raiden/p/drum5/r/7 run return 0
execute if score #pt rdm matches 125 if function rlk:boss/raiden/p/drum5/r/8 run return 0
execute if score #pt rdm matches ..121 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..121 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 122..124 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 125.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 120 run function rlk:boss/raiden/p/drum5/k/120
execute at @s if score #pt rdm matches 121 run function rlk:boss/raiden/p/drum5/k/121
execute at @s if score #pt rdm matches 122 run function rlk:boss/raiden/p/drum5/k/122
execute at @s if score #pt rdm matches 123 run function rlk:boss/raiden/p/drum5/k/123
execute at @s if score #pt rdm matches 124 run function rlk:boss/raiden/p/drum5/k/124
execute if score #pt rdm matches 125 as @e[type=minecraft:text_display,tag=rlk_rd_t125] run data modify entity @s {} merge from entity @s data.a
