# 패턴 2 두 번, 쉼, 두 번: 40 ~ 47틱
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 41 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/duo/met/3
execute if score #pt rdm matches 42 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 41..46 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 42..46 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 47 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/duo/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/duo/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/duo/k/42
execute if score #pt rdm matches 43 as @e[type=minecraft:text_display,tag=rlk_rd_t43] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 44 at @s rotated as @s rotated ~ 0 positioned ^2.63 ^0 ^1 positioned ~ 201 ~ rotated ~160 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/duo/k/47
