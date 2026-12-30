# 체력이 멎는 곳(@s = 몸): 봉인이 풀리기 전에는 35%, 그 뒤로는 10%, 시계에서는 바퀴마다 6.6 · 3.3 · 1%
scoreboard players set #t rdm 350
execute if score #sld rdm matches 1 run scoreboard players set #t rdm 100
execute if score #ph rdm matches 7 if score #lap rdm matches 1 run scoreboard players set #t rdm 66
execute if score #ph rdm matches 7 if score #lap rdm matches 2 run scoreboard players set #t rdm 33
execute if score #ph rdm matches 7 if score #lap rdm matches 3 run scoreboard players set #t rdm 10
function rlk:boss/raiden/p3/level
scoreboard players operation #mbFloor mb = #t2 rdm
