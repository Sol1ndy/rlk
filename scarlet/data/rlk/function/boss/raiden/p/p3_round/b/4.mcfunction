# 패턴 56 등을 맞대고: 32 ~ 39틱
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 39 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_round/met/2
execute if score #pt rdm matches ..34 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g1] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches ..33 run function rlk:boss/raiden/p/p3_round/follow/h2
execute if score #pt rdm matches 36.. if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g2] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 34 run function rlk:boss/raiden/ally/again
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/p3_round/k/35
execute if score #pt rdm matches 36 at @e[type=minecraft:marker,tag=rlk_rd_tv_h2,limit=1] positioned ^ ^ ^3 positioned ~ 204.4 ~ rotated ~180 37 run function rlk:boss/raiden/fx/snd/p3/thrust
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/p3_round/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_round/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_round/k/39
