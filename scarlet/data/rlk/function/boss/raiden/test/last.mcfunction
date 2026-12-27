# 체력을 10 % 로(@s = 몸): 오프닝의 검기는 갈라진 것으로
scoreboard players set #fvn rdm 1
scoreboard players set #fvo rdm 1
function rlk:boss/raiden/p3/floor
scoreboard players set #t rdm 100
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
scoreboard players set #mbFloorHit mb 1
