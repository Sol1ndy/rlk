# 패턴 43 엇박 두 번 (이르게): 40 ~ 47틱
execute if score #pt rdm matches 42 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 42 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_a/met/3
execute if score #pt rdm matches 42..45 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 40 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_hide2_a/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/p3_hide2_a/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_hide2_a/k/42
execute if score #pt rdm matches 43 as @e[type=minecraft:text_display,tag=rlk_rd_t43] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_hide2_a/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_hide2_a/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/p3_hide2_a/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_hide2_a/k/47
