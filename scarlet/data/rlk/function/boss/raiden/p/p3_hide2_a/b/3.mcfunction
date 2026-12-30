# 패턴 43 엇박 두 번 (이르게): 24 ~ 31틱
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 25 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_a/met/2
execute if score #pt rdm matches 28 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 25.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 28.. run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches ..29 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_a2] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/p3_hide2_a/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/p3_hide2_a/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_hide2_a/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_hide2_a/k/27
execute if score #pt rdm matches 30 at @e[type=minecraft:marker,tag=rlk_rd_tv_a2,limit=1] positioned ^ ^ ^3.722 positioned ~ 203.2 ~ rotated ~180 16 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
