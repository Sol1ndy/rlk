# 패턴 56 등을 맞대고: 16 ~ 23틱
execute if score #pt rdm matches 21 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 21 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_round/met/1
execute if score #pt rdm matches 18.. if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g1] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 16 run function rlk:boss/raiden/ally/again
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_round/k/17
execute if score #pt rdm matches 18 at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] positioned ^ ^ ^3 positioned ~ 204.4 ~ rotated ~180 37 run function rlk:boss/raiden/fx/snd/p3/thrust
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_round/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/p3_round/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/p3_round/k/21
