# 패턴 3 길어지는 찌르기: 88 ~ 95틱
execute if score #pt rdm matches 88 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 95 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 95 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/long/met/4
execute if score #pt rdm matches 95 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/long
execute if score #pt rdm matches ..89 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..89 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 90..93 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/long/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/long/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/long/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/long/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/long/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/long/k/94
execute if score #pt rdm matches 95 as @e[type=minecraft:text_display,tag=rlk_rd_t95] run data modify entity @s {} merge from entity @s data.a
