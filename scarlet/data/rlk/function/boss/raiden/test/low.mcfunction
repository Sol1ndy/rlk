# 체력을 35 % 로(@s = 몸): 봉인이 풀리기 전으로. 하던 것이 끝난 다음 틱에 장면 j 가 시작된다
function rlk:boss/raiden/ally/off
scoreboard players set #sld rdm 0
scoreboard players set #due rdm 0
scoreboard players set #sq rdm 5
function rlk:boss/raiden/p3/floor
scoreboard players set #t rdm 350
function rlk:boss/raiden/p3/level
scoreboard players operation @s mhpC = #t2 rdm
scoreboard players set #mbFloorHit mb 1
