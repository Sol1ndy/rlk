# 패턴 35 소용돌이의 손: 24 ~ 31틱
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 31 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_rift/met/2
execute if score #pt rdm matches ..25 run function rlk:boss/raiden/p/p3_rift/follow/h2
execute if score #pt rdm matches 29.. run function rlk:boss/raiden/p/p3_rift/follow/h3
execute if score #pt rdm matches 24 run function rlk:boss/raiden/rig3/volt/v_h/high
execute if score #pt rdm matches 26 at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ^ ^ ^1.7 positioned ~ 202.7 ~ rotated ~180 19 run function rlk:boss/raiden/fx/snd/p3/vortex_shut
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_rift/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_rift/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_rift/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_rift/k/30
execute if score #pt rdm matches 31 as @e[type=minecraft:text_display,tag=rlk_rd_t31] run data modify entity @s {} merge from entity @s data.a
