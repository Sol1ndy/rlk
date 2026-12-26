# 패턴 3 길어지는 찌르기: 64 ~ 71틱
execute if score #pt rdm matches 67 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 67 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/long/met/3
execute if score #pt rdm matches 71 run scoreboard players set #left rdm 14
execute if score #pt rdm matches 67.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 64 run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 71 run function rlk:boss/raiden/core/go/draw
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/long/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/long/k/65
execute if score #pt rdm matches 66 as @e[type=minecraft:text_display,tag=rlk_rd_t66] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 70 run function rlk:boss/raiden/core/dist
