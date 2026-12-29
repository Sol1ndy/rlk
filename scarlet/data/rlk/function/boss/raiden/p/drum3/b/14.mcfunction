# 패턴 13 북 3: 112 ~ 119틱
execute if score #pt rdm matches 119 if function rlk:boss/raiden/p/drum3/r/5 run return 0
execute if score #pt rdm matches ..115 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..115 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 116..118 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 119 run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 114 run function rlk:boss/raiden/p/drum3/k/114
execute at @s if score #pt rdm matches 115 run function rlk:boss/raiden/p/drum3/k/115
execute at @s if score #pt rdm matches 116 run function rlk:boss/raiden/p/drum3/k/116
execute at @s if score #pt rdm matches 117 run function rlk:boss/raiden/p/drum3/k/117
execute at @s if score #pt rdm matches 118 run function rlk:boss/raiden/p/drum3/k/118
execute if score #pt rdm matches 119 as @e[type=minecraft:text_display,tag=rlk_rd_t119] run data modify entity @s {} merge from entity @s data.a
