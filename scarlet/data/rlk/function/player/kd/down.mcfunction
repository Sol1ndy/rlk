# 완전히 넘어짐 (@s = 플레이어): 이제 누워 있는다. 맞을 수 있다(또 넘어지지는 않는다)
scoreboard players set #kd sk 2
scoreboard players set #kdT sk 0
execute if score #kdB sk matches 1.. run return run function rlk:player/kd/kip
function rlk:char/motion/go/kd_lie
function rlk:char/motion/control/lock
