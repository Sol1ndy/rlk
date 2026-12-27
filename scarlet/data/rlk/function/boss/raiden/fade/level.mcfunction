# 체력(@s = 몸): 10% 에서 떨어진 손마다 2%
scoreboard players set #t rdm -20
scoreboard players operation #t rdm *= #hnd rdm
scoreboard players add #t rdm 100
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
scoreboard players operation #mbFloor mb = #t2 rdm
