# 패턴 16 빠르게 네 번 베기: 32 ~ 39틱
execute if score #pt rdm matches ..34 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 35.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/cuts/k/32
execute if score #pt rdm matches 33 as @e[type=minecraft:text_display,tag=rlk_rd_t33] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/cuts/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/cuts/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/cuts/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/cuts/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/cuts/k/39
