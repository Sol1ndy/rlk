# 패턴 35 소용돌이의 손: 32 ~ 39틱
execute if score #pt rdm matches ..35 run function rlk:boss/raiden/p/p3_rift/follow/h3
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/p3_rift/k/33
execute if score #pt rdm matches 36 at @e[type=minecraft:marker,tag=rlk_rd_rf_h2,limit=1] positioned ^ ^ ^1.7 positioned ~ 202.7 ~ rotated ~180 19 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
execute if score #pt rdm matches 38 at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ^ ^ ^1.6 positioned ~ 204.2 ~ rotated ~180 53 run function rlk:boss/raiden/fx/snd/p3/swing
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_rift/k/39
