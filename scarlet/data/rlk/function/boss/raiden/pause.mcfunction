# 플레이어가 죽었거나 나갔다(@s = 몸): 도는 패턴을 거둔다. 돌아오면 쉬는 데부터 다시 싸운다
execute if score #pat rdm matches 1.. run function rlk:boss/raiden/core/pat/cut
function rlk:boss/raiden/fx/clear
scoreboard players set #btOn tmp 1
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
execute if score #rec rdm matches ..23 run scoreboard players set #rec rdm 24
scoreboard players set #mv rdm -1
