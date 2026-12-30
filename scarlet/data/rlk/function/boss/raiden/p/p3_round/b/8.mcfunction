# 패턴 56 등을 맞대고: 64 ~ 71틱
execute if score #pt rdm matches ..70 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g3] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches ..69 run function rlk:boss/raiden/p/p3_round/follow/h4
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/p3_round/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_round/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_round/k/67
execute if score #pt rdm matches 71 at @e[type=minecraft:marker,tag=rlk_rd_tv_g3,limit=1] positioned ^ ^ ^2.6 positioned ~ 202.8 ~ rotated ~180 15 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
