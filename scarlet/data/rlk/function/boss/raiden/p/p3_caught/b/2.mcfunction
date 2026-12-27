# 패턴 38 붙잡힌 칼: 16 ~ 23틱
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 17 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_caught/met/1
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_caught/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_caught/k/17
execute if score #pt rdm matches 19 run function rlk:boss/raiden/rig3/volt/v_b/low
execute if score #pt rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-1.26 ^0 ^3.76 positioned ~ 201 ~ rotated ~76 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 22 run function rlk:boss/raiden/rig3/volt/v_b/off
