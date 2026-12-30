# /reload 뒤(@s = 몸): 둘째 리그를 다시 세우고 하던 것을 쉬는 데부터. 장면이 돌고 있으면 장면의 것이다
function rlk:boss/raiden/rig2/init
execute if score #ph rdm matches 3 run return 0
execute if score #ph rdm matches 5 run return 0
function rlk:boss/raiden/rig2/spawn
scoreboard players set #mbNpOwn mb 1
scoreboard players set #lock rdm 0
function rlk:boss/raiden/drum/due
execute if score #ph rdm matches 5 run return 0
function rlk:boss/raiden/p2/halt
scoreboard players set #rec rdm 8
function rlk:boss/raiden/p2/look
function rlk:boss/raiden/rig2/play/p2_idle
