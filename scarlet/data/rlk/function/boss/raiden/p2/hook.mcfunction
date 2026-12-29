# 1페이즈 뒤의 한 틱(@s = 몸, 훅 tick): 모듈이 먼저, 리그가 뒤에 돈다. 장면이 도는 동안의 리그는 장면의 것이고, 다섯째 북 뒤의 것은 out/tick 이 돌린다
execute if score #ph rdm matches 3 run return run function rlk:boss/raiden/p2/scene
execute if score #ph rdm matches 5 run return run function rlk:boss/raiden/out/tick
execute if score #wt rdm matches 1.. run scoreboard players remove #wt rdm 1
function rlk:boss/raiden/p2/tick
# 박자가 멎어 있는 틱에는 리그도 선다
execute if score #wt rdm matches 1..5 run return run scoreboard players set #mbQk mb 3
execute if score #bk rdm matches 1.. at @s run function rlk:boss/raiden/rig2/tick
execute unless score #bk rdm matches 1.. run function rlk:boss/raiden/rig2/tick
execute if score #pat rdm matches 1.. run scoreboard players set #mbQk mb 1
execute if score #bk rdm matches 1.. if score #mbQk mb matches 1 run scoreboard players set #mbQk mb 2
execute if score #pat rdm matches 21 if score #pt rdm matches 20..33 if score #qk opt matches 17.. run scoreboard players set #mbQk mb 0
execute if score #wt rdm matches 6 run scoreboard players set #mbQk mb 2
