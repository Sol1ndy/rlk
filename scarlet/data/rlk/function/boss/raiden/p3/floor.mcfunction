# 체력이 멎는 곳(@s = 몸): 오프닝의 검기를 쓰기 전에는 35%, 그 뒤로는 10%
scoreboard players set #t rdm 350
execute if score #fvn rdm matches 1.. run scoreboard players set #t rdm 100
function rlk:boss/raiden/p3/level
scoreboard players operation #mbFloor mb = #t2 rdm
