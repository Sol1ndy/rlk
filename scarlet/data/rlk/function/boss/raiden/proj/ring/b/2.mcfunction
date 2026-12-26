# 10 ~ 14걸음(@s = 고리의 가운데): 다음 틱에 선이 플레이어를, 또는 퍼펙트 닷지의 창이 열린 동안이면 닷지를 시작한 자리를 지나는가
execute if score @s rdm matches 10 at @e[tag=rlk_body,limit=1] if entity @s[distance=8.45..9.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 10 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=8.45..9.65] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 11 at @e[tag=rlk_body,limit=1] if entity @s[distance=9.25..10.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 11 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=9.25..10.45] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 12 at @e[tag=rlk_body,limit=1] if entity @s[distance=10.05..11.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 12 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=10.05..11.25] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 13 at @e[tag=rlk_body,limit=1] if entity @s[distance=10.85..12.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 13 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=10.85..12.05] run return run function rlk:boss/raiden/proj/ring/hit
execute if score @s rdm matches 14 at @e[tag=rlk_body,limit=1] if entity @s[distance=11.65..12.85] run return run function rlk:boss/raiden/proj/ring/hit
execute if score #dgEnd cb > #now cb if score @s rdm matches 14 at @e[type=minecraft:interaction,tag=rlk_dgo,limit=1] if entity @s[distance=11.65..12.85] run return run function rlk:boss/raiden/proj/ring/hit
