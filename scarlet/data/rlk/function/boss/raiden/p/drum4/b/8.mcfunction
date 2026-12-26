# 패턴 14 북 4: 64 ~ 71틱
execute if score #pt rdm matches 67 if function rlk:boss/raiden/p/drum4/r/1 run return 0
execute if score #pt rdm matches 67..69 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..66 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 67..69 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 70.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/drum4/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/drum4/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/drum4/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/drum4/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/drum4/k/68
execute if score #pt rdm matches 69 as @e[type=minecraft:text_display,tag=rlk_rd_t69] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 70 run function rlk:boss/raiden/p/drum4/k/70
execute at @s if score #pt rdm matches 71 run function rlk:boss/raiden/p/drum4/k/71
