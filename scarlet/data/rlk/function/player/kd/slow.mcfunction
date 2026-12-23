# 천천히 일어나기 (@s = 플레이어; 5초가 지남, 34틱). 일어나는 동안은 맞지 않는다
scoreboard players set #kd sk 3
scoreboard players set #kdT sk 0
scoreboard players set @s dashInvT 36
function rlk:char/motion/go/kd_up
function rlk:char/motion/control/lock
