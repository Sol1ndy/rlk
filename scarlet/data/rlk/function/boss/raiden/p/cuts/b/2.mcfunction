# 패턴 16 빠르게 네 번 베기: 16 ~ 23틱
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 17 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cuts/met/1
execute if score #pt rdm matches 17..20 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 16 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 17..20 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 21.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/cuts/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/cuts/k/17
execute if score #pt rdm matches 18 as @e[type=minecraft:text_display,tag=rlk_rd_t18] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/cuts/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/cuts/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/cuts/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/cuts/k/23
