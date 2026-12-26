# 패턴 13 북 3: 72 ~ 79틱
execute if score #pt rdm matches 73 if function rlk:boss/raiden/p/drum3/r/3 run return 0
execute if score #pt rdm matches 73..75 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 72 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 73..75 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 76.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/drum3/k/72
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/drum3/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/drum3/k/74
execute if score #pt rdm matches 75 as @e[type=minecraft:text_display,tag=rlk_rd_t75] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/drum3/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/drum3/k/77
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/drum3/k/78
execute at @s if score #pt rdm matches 79 run function rlk:boss/raiden/p/drum3/k/79
