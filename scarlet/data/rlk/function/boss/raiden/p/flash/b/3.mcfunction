# 패턴 4 파고들어 세 번, 옆에서 한 번: 24 ~ 31틱
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 24 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/flash/met/2
execute if score #pt rdm matches 25 run scoreboard players set #left rdm 7
execute if score #pt rdm matches ..29 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 25..29 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 30.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/flash/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/flash/k/25
execute if score #pt rdm matches 26 as @e[type=minecraft:text_display,tag=rlk_rd_t26] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/flash/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/flash/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/flash/k/31
