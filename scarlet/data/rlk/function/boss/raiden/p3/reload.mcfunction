# /reload 뒤(@s = 몸): 리그를 다시 세우고 하던 것을 쉬는 데부터
execute if score #ph rdm matches 9 run return run function rlk:boss/raiden/end/reload
function rlk:boss/raiden/rig3/init
execute at @s run function rlk:boss/raiden/rig3/spawn
function rlk:boss/raiden/fade/hands
scoreboard players set #mbNpOwn mb 1
scoreboard players set #lock rdm 0
execute if score #ph rdm matches 7.. run return run function rlk:boss/raiden/fade/reload
function rlk:boss/raiden/p3/pause
execute if score @s grgT matches 1.. run return 0
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
scoreboard players set #stg rdm 0
scoreboard players set #rdy rdm 0
