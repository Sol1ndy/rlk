# 패턴 56 등을 맞대고: 24 ~ 31틱
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g1] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 27.. run function rlk:boss/raiden/p/p3_round/follow/h2
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_round/k/26
execute if score #pt rdm matches 27 if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g1,limit=1] positioned ^ ^ ^2.6 positioned ~ 202.8 ~ rotated ~180 15 run function rlk:boss/raiden/fx/snd/p3/thrust
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_round/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_round/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_round/k/31
