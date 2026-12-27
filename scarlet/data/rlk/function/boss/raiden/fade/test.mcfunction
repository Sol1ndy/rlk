# 시험(@s = 몸, test/three): 손 #t5 개가 떨어진 판부터, 86 이면 빈손부터
execute if score @s grgT matches 1.. run function rlk:bal/grog/end
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
function rlk:boss/raiden/core/pat/cut
execute at @s run function rlk:boss/raiden/rig3/spawn
function rlk:boss/raiden/fade/enter
scoreboard players operation #hnd rdm = #t5 rdm
function rlk:boss/raiden/fade/hands
function rlk:boss/raiden/fade/level
execute if score #tst rdm matches 86 run function rlk:mboss/music/stop
execute if score #tst rdm matches 86 run return run function rlk:boss/raiden/fade/bare_now
function rlk:boss/raiden/fade/round
