# 15 ~ 19걸음(@s = 고리의 가운데): 다음 틱에 선이 플레이어를, 또는 퍼펙트 닷지의 창이 열린 동안이면 닷지를 시작한 자리를 지나는가
execute if score @s rdm matches 15 at @e[tag=rlk_body,limit=1] if entity @s[distance=12.45..13.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 15 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=12.45..13.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 16 at @e[tag=rlk_body,limit=1] if entity @s[distance=13.25..14.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 16 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=13.25..14.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 17 at @e[tag=rlk_body,limit=1] if entity @s[distance=14.05..15.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 17 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=14.05..15.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 18 at @e[tag=rlk_body,limit=1] if entity @s[distance=14.85..16.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 18 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=14.85..16.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 19 at @e[tag=rlk_body,limit=1] if entity @s[distance=15.65..16.85] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 19 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=15.65..16.85] run return run function rlk:boss/raiden/proj/ring/hit
