# 바닥에 닿았다(@s = 몸): 도는 것이 끝난 다음 틱에 ai3/due 가 이어 간다
scoreboard players set #mbFloorHit mb 0
execute if score #ph rdm matches 6 if score #fvn rdm matches 0 run scoreboard players set #due rdm 1
execute if score #ph rdm matches 6 if score #fvn rdm matches 1.. run scoreboard players set #due rdm 2
