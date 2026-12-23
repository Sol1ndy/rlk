# 넉다운 중에 또 강제 넉다운에 맞았다(@s = 몸, core/skc/go). 넘어지는 중이면 그대로, 일어나는 중이면 다시 넘어진다. 아직 등이 바닥에 있으면 누운
# 시간을 처음부터 센다: 누워 있는 동안은 한 넉다운에 2번까지(#kda), 그 뒤로는 피해뿐이다. 체력이 바닥(#fl)에 닿았으면 일어나서 장면으로 넘어간다.
execute unless score #fl hr matches 0 run return 0
execute if score #kd hr matches 69.. run return 0
execute if score #kd hr matches ..15 run return run function rlk:boss/scarlet/core/kd/start
execute if score #kd hr matches 21.. if score #kda hr matches 2.. run return 0
scoreboard players add #kda hr 1
scoreboard players set #kd hr 69
