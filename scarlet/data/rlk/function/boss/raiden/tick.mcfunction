# 싸움의 한 틱(@s = 몸): 모듈이 먼저, 리그가 뒤에 돈다
execute if score #ph rdm matches 0 run function rlk:boss/raiden/core/intro/done
execute if score #ph rdm matches 1 run function rlk:boss/raiden/core/fight
execute if score #ph rdm matches 3..5 run return run function rlk:boss/raiden/p2/hook
execute if score #ph rdm matches 6..9 run return run function rlk:boss/raiden/p3/hook
execute if score #bk rdm matches 1.. at @s run function rlk:boss/raiden/rig/tick
execute unless score #bk rdm matches 1.. run function rlk:boss/raiden/rig/tick
execute if score #pat rdm matches 1.. run scoreboard players set #mbQk mb 1
execute if score #bk rdm matches 1.. if score #mbQk mb matches 1 run scoreboard players set #mbQk mb 2
execute if score #pat rdm matches 8 if score #pt rdm matches 16..29 if score #qk opt matches 17.. run scoreboard players set #mbQk mb 0
execute if score #pat rdm matches 62 if score #pt rdm matches 16..28 if score #qk opt matches 9.. run scoreboard players set #mbQk mb 0
