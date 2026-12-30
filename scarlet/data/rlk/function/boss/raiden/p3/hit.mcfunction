# 플레이어의 타격이 들어왔다(on_hit, @s = 몸): 점수만 세운다. 할 일은 같은 틱의 p3/tick 이 한다
execute if score #sld rdm matches 1 run scoreboard players set #alH rdm 1
# 시계에서는 빈틈의 피해뿐이다
execute if score #ph rdm matches 7.. run return 0
execute if score @s grgT matches 1.. run return 0
execute if score #skillDmg tmp matches 1 run return run function rlk:boss/raiden/core/skc/hit
execute if score #kd rdm matches 1.. run return 0
execute unless score #basic tmp matches 1 run return 0
execute if score #pat rdm matches 37 if score #pt rdm matches 11..25 run return run scoreboard players set #cgt rdm 1
execute if entity @a[tag=player,scores={atkStep=3},limit=1] run function rlk:boss/raiden/ai3/greed
