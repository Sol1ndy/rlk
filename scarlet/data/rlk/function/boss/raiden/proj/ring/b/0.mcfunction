# 0 ~ 4걸음(@s = 고리의 가운데): 다음 틱에 선이 플레이어를, 또는 퍼펙트 닷지의 창이 열린 동안이면 닷지를 시작한 자리를 지나는가
execute if score @s rdm matches 0 at @e[tag=rlk_body,limit=1] if entity @s[distance=..1.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 0 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=..1.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 1 at @e[tag=rlk_body,limit=1] if entity @s[distance=1.25..2.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 1 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=1.25..2.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 2 at @e[tag=rlk_body,limit=1] if entity @s[distance=2.05..3.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 2 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=2.05..3.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 3 at @e[tag=rlk_body,limit=1] if entity @s[distance=2.85..4.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 3 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=2.85..4.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 4 at @e[tag=rlk_body,limit=1] if entity @s[distance=3.65..4.85] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 4 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=3.65..4.85] run return run function rlk:boss/raiden/proj/ring/hit
