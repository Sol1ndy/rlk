# 패턴 1 큰 걸음 베기: 64 ~ 71틱
execute if score #pt rdm matches 65 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 65 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/step/met/2
execute if score #pt rdm matches 65.. run function rlk:mboss/mv/turn {max:13}
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/step/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/step/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/step/k/66
execute if score #pt rdm matches 67 as @e[type=minecraft:text_display,tag=rlk_rd_t67] run data modify entity @s {} merge from entity @s data.a
