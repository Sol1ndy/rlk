# 패턴 35 소용돌이의 손: 40 ~ 47틱
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 41 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_rift/met/3
execute if score #pt rdm matches 41 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/rift
execute if score #pt rdm matches 43.. run function rlk:boss/raiden/p/p3_rift/follow/h4r
execute if score #pt rdm matches 43.. run function rlk:boss/raiden/p/p3_rift/follow/h4l
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_rift/k/40
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_rift/k/42
execute if score #pt rdm matches 46 at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ^ ^ ^1.6 positioned ~ 204.2 ~ rotated ~180 53 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
