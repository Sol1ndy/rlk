# 패턴 3 길어지는 찌르기: 48 ~ 55틱
execute if score #pt rdm matches 53 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 53 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/long/met/2
execute if score #pt rdm matches 48 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 53.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 48 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 49..50 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/long/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/long/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/long/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/long/k/51
execute if score #pt rdm matches 52 as @e[type=minecraft:text_display,tag=rlk_rd_t52] run data modify entity @s {} merge from entity @s data.a
