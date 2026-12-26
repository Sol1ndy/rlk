# 패턴 1 큰 걸음 베기: 32 ~ 39틱
execute if score #pt rdm matches 37 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 37 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/step/met/1
execute if score #pt rdm matches 37.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/step/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/step/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/step/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/step/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/step/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/step/k/37
execute if score #pt rdm matches 38 as @e[type=minecraft:text_display,tag=rlk_rd_t38] run data modify entity @s {} merge from entity @s data.a
