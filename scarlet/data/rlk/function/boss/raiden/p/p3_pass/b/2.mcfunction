# 패턴 31 다섯 손으로 다섯 번: 16 ~ 23틱
execute if score #pt rdm matches 19 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 19 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass/met/1
execute if score #pt rdm matches 22 run scoreboard players set #left rdm 8
execute if score #pt rdm matches 19.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..17 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 22.. run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_pass/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_pass/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_pass/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_pass/k/19
execute if score #pt rdm matches 20 as @e[type=minecraft:text_display,tag=rlk_rd_t20] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/p3_pass/k/21
execute if score #pt rdm matches 22 run function rlk:boss/raiden/rig3/volt/v_h/high
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/p3_pass/k/23
