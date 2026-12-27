# 플레이어가 죽었거나 나갔다(@s = 몸, pause): 하던 것을 거둔다. 빈손의 그녀는 기다린다
execute if score #ph rdm matches 8.. run return 0
execute if score #ph rdm matches 7 run return run function rlk:boss/raiden/fade/pause
# 처음 쓰던 오프닝의 검기는 돌아와서 처음부터 다시 온다
execute if score #pat rdm matches 44 if score #fvn rdm matches 1 run function rlk:boss/raiden/p3/unfive
function rlk:boss/raiden/core/pat/cut
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
execute if score #rec rdm matches ..5 run scoreboard players set #rec rdm 6
scoreboard players set #mv rdm -1
