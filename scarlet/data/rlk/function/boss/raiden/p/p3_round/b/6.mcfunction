# 패턴 56 등을 맞대고: 48 ~ 55틱
execute if score #pt rdm matches ..52 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g2] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/p/p3_round/follow/h3
execute if score #pt rdm matches 54.. if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g3] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_round/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_round/k/49
execute if score #pt rdm matches 52 run function rlk:boss/raiden/ally/again
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_round/k/53
execute if score #pt rdm matches 54 at @e[type=minecraft:marker,tag=rlk_rd_tv_h3,limit=1] positioned ^ ^ ^3 positioned ~ 204.4 ~ rotated ~180 37 run function rlk:boss/raiden/fx/snd/p3/thrust
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_round/k/55
