# 패턴 16 빠르게 네 번 베기: 24 ~ 31틱
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 24 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cuts/met/2
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 31 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/cuts/met/3
execute if score #pt rdm matches ..27 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 31 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..27 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 28..30 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 31 run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/cuts/k/24
execute if score #pt rdm matches 25 as @e[type=minecraft:text_display,tag=rlk_rd_t25] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/cuts/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/cuts/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/cuts/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/cuts/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/cuts/k/31
