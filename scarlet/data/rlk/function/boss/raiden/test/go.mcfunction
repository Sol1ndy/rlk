# 패턴 #tst 를 지금 시작한다(@s = 몸)
execute if score @s grgT matches 1.. run return 0
execute if score #kd rdm matches 1.. run return 0
execute if score #pat rdm matches 1.. run function rlk:boss/raiden/core/pat/cut
scoreboard players set #opn rdm 0
scoreboard players set #fs rdm 0
scoreboard players operation #nx rdm = #tst rdm
function rlk:boss/raiden/ai/start
