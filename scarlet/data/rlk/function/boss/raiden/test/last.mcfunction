# 싸움의 끝으로(@s = 몸): 시계의 셋째 빈틈이 끝난 것과 같다. 장면 h 가 시작된다
execute if score @s grgT matches 1.. run function rlk:bal/grog/end
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
function rlk:boss/raiden/core/pat/cut
scoreboard players set #sld rdm 1
scoreboard players set #ph rdm 7
scoreboard players set #lap rdm 3
function rlk:boss/raiden/p3/floor
scoreboard players operation @s mhpC = #mbFloor mb
function rlk:boss/raiden/end/start
