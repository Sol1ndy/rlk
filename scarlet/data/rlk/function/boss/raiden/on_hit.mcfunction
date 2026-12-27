# 플레이어의 타격이 들어왔다(combat/apply 한가운데, @s = 몸): 점수만 세운다
execute if score #ph rdm matches 3..5 run return run function rlk:boss/raiden/drum/hit
execute if score #ph rdm matches 6..9 run return run function rlk:boss/raiden/p3/hit
execute if score @s grgT matches 1.. run return 0
execute if score #skillDmg tmp matches 1 run return run function rlk:boss/raiden/core/skc/hit
execute if score #kd rdm matches 1.. run return 0
execute if score #basic tmp matches 1 if entity @a[tag=player,scores={atkStep=3},limit=1] run function rlk:boss/raiden/ai/greed
