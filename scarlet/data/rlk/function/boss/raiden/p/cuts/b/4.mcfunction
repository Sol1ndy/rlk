# 패턴 16 빠르게 네 번 베기: 32 ~ 39틱
execute if score #pt rdm matches 35 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 35 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cuts/met/3
execute if score #pt rdm matches 35.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 35.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/cuts/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/cuts/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/cuts/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/cuts/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/cuts/k/36
execute if score #pt rdm matches 37 as @e[type=minecraft:text_display,tag=rlk_rd_t37] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/cuts/k/38
