# 바닥에 닿았다(@s = 몸): 35 % 와 10 % 에서는 도는 것이 끝난 다음 틱에 장면과 시계가 온다(ai3/due). 시계의 셋째 빈틈에서는 이 틱에 싸움이 끝난다
scoreboard players set #mbFloorHit mb 0
execute if score #ph rdm matches 6 if score #sld rdm matches 0 run scoreboard players set #due rdm 1
execute if score #ph rdm matches 6 if score #sld rdm matches 1 run scoreboard players set #due rdm 2
execute if score #ph rdm matches 7 if score #lap rdm matches 3 if score #opn rdm matches 1.. run function rlk:boss/raiden/end/start
