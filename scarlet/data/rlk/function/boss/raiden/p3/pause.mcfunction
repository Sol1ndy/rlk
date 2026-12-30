# 플레이어가 죽었거나 나갔다(@s = 몸, pause): 하던 것을 거둔다. 장면은 스스로 멈춘다
execute if score #ph rdm matches 8.. run return 0
execute if score #ph rdm matches 7 run return run function rlk:boss/raiden/clock/again
function rlk:boss/raiden/core/pat/cut
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
execute if score #rec rdm matches ..5 run scoreboard players set #rec rdm 6
scoreboard players set #mv rdm -1
