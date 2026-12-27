# 플레이어가 죽었거나 나갔다(@s = 몸): 하던 것을 거둔다. 돌아오면 쉬는 데부터 다시 싸운다
execute if score #ph rdm matches 3..5 run return run function rlk:boss/raiden/p2/pause
execute if score #ph rdm matches 6..9 run return run function rlk:boss/raiden/p3/pause
function rlk:boss/raiden/core/pat/cut
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
execute if score #rec rdm matches ..7 run scoreboard players set #rec rdm 8
scoreboard players set #mv rdm -1
