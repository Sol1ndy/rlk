# 패턴 2 되돌려 베기: 48 ~ 55틱
execute if score #pt rdm matches 51 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 51 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/back/met/2
execute if score #pt rdm matches 51.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 48 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/back/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/back/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/back/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/back/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/back/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/back/k/53
execute if score #pt rdm matches 54 as @e[type=minecraft:text_display,tag=rlk_rd_t54] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 55 run function rlk:boss/raiden/core/dist
