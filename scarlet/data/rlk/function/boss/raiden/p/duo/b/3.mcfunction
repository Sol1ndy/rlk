# 패턴 2 두 번, 쉼, 두 번: 24 ~ 31틱
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 24 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/duo/met/2
execute if score #pt rdm matches 26 run scoreboard players set #left rdm 8
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 26.. run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/duo/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/duo/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/duo/k/26
execute if score #pt rdm matches 27 as @e[type=minecraft:text_display,tag=rlk_rd_t27] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 29 at @s rotated as @s rotated ~ 0 positioned ^-0.45 ^0 ^-0.11 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
