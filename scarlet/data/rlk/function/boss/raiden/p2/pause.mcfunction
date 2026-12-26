# 플레이어가 죽었거나 나갔다(@s = 몸). 장면은 스스로 다시 시작하고, 다섯째 북이 터진 뒤면 돌아와서 끝까지 간다
execute unless score #ph rdm matches 4 run return 0
function rlk:boss/raiden/drum/due
execute unless score #ph rdm matches 4 run return 0
function rlk:boss/raiden/p2/halt
scoreboard players set #rec rdm 8
function rlk:boss/raiden/p2/idle
function rlk:boss/raiden/p2/still
# 바람은 돌아온 틱에 다시 부른다
execute if score #dk rdm matches 4.. run scoreboard players set #wnd rdm 1
