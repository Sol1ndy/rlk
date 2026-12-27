# 체력을 35 % 로(@s = 몸): 오프닝의 검기를 아직 쓰지 않은 것으로
scoreboard players set #fvn rdm 0
scoreboard players set #fvo rdm 0
scoreboard players set #fvw rdm 0
scoreboard players set #due rdm 0
scoreboard players set #sq rdm 5
function rlk:boss/raiden/p3/floor
scoreboard players set #t rdm 350
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
scoreboard players set #mbFloorHit mb 1
