# 플레이 카메라의 거리(@s = 몸, #cam 백분의 1칸): 홍련과 함께면 4.5칸, 시계에서는 6.0칸까지 한 틱에 0.1칸씩
execute if score #cam rdm matches ..349 run scoreboard players set #cam rdm 350
scoreboard players set #t rdm 450
execute if score #ph rdm matches 7 run scoreboard players set #t rdm 600
execute if score #cam rdm = #t rdm run return 0
execute if score #cam rdm < #t rdm run return run function rlk:boss/raiden/ally/cam/out
function rlk:boss/raiden/ally/cam/in
