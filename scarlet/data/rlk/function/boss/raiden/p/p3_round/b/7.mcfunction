# 패턴 56 등을 맞대고: 56 ~ 63틱
execute if score #pt rdm matches 57 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 57 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_round/met/3
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g3] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 63 run function rlk:boss/raiden/p/p3_round/follow/h4
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/p3_round/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/p3_round/k/57
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/p3_round/k/62
execute if score #pt rdm matches 63 if score #alG rdm matches 1 at @e[type=minecraft:marker,tag=rlk_rd_tv_g3,limit=1] positioned ^ ^ ^2.6 positioned ~ 202.8 ~ rotated ~180 15 run function rlk:boss/raiden/fx/snd/p3/thrust
