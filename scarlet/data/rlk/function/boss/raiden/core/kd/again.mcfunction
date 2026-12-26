# 넉다운 중에 또 강제 넉다운에 맞았다(@s = 몸). 넘어지는 중이면 그대로, 누워 있으면 누운 시간을 처음부터(2번까지), 일어나는 중이면 다시 넘어진다
execute unless score #t5 rdm matches 2.. run return 0
execute if score #kd rdm matches 69.. run return 0
execute if score #kd rdm matches ..15 run return run function rlk:boss/raiden/core/kd/start
execute if score #kd rdm matches ..20 run return 0
execute if score #kda rdm matches 2.. run return 0
scoreboard players add #kda rdm 1
scoreboard players set #kd rdm 68
