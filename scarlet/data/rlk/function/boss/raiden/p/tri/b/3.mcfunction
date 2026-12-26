# 패턴 1 빠르게 세 번 베기: 24 ~ 31틱
execute if score #pt rdm matches 29 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 29 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/tri/met/3
execute if score #pt rdm matches 29 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/tri
execute if score #pt rdm matches 24 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 25..27 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 24 at @s rotated as @s rotated ~ 0 positioned ^-0.19 ^0 ^0.17 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/tri/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/tri/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/tri/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/tri/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/tri/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/tri/k/30
execute if score #pt rdm matches 31 as @e[type=minecraft:text_display,tag=rlk_rd_t31] run data modify entity @s {} merge from entity @s data.a
