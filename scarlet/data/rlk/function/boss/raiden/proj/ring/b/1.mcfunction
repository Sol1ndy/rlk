# 5 ~ 9걸음(@s = 고리의 가운데): 다음 틱에 선이 플레이어를, 또는 퍼펙트 닷지의 창이 열린 동안이면 닷지를 시작한 자리를 지나는가
execute if score @s rdm matches 5 at @e[tag=rlk_body,limit=1] if entity @s[distance=4.45..5.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 5 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=4.45..5.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 6 at @e[tag=rlk_body,limit=1] if entity @s[distance=5.25..6.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 6 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=5.25..6.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 7 at @e[tag=rlk_body,limit=1] if entity @s[distance=6.05..7.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 7 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=6.05..7.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 8 at @e[tag=rlk_body,limit=1] if entity @s[distance=6.85..8.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 8 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=6.85..8.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 9 at @e[tag=rlk_body,limit=1] if entity @s[distance=7.65..8.85] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 9 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=7.65..8.85] run return run function rlk:boss/raiden/proj/ring/hit
