# 완전히 넘어짐 (@s = 플레이어): 이제 누워 있는다. 일어날 수 있게 된 다음 틱부터는 맞는다(또 넘어지지는 않는다)
scoreboard players set #kd sk 2
scoreboard players set #kdT sk 0
function rlk:char/motion/go/kd_lie
function rlk:char/motion/control/lock
