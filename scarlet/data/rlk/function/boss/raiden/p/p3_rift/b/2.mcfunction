# 패턴 35 소용돌이의 손: 16 ~ 23틱
execute if score #pt rdm matches 21 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 21 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_rift/met/1
execute if score #pt rdm matches 19.. run function rlk:boss/raiden/p/p3_rift/follow/h2
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_rift/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_rift/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_rift/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/p3_rift/k/20
execute if score #pt rdm matches 21 as @e[type=minecraft:text_display,tag=rlk_rd_t21] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/p3_rift/k/23
