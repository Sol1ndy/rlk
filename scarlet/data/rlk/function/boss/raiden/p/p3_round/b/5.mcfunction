# 패턴 56 등을 맞대고: 40 ~ 47틱
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g2] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 45.. run function rlk:boss/raiden/p/p3_round/follow/h3
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_round/k/44
execute if score #pt rdm matches 45 if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g2,limit=1] positioned ^ ^ ^2.6 positioned ~ 202.8 ~ rotated ~180 15 run function rlk:boss/raiden/fx/snd/p3/thrust
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_round/k/47
