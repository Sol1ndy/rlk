# 빠르게 일어나기 (@s = 플레이어; 스페이스바): 차고 일어선다(13틱). 일어나는 동안은 맞지 않는다. 누르고 있는 스페이스바로 바로 뛰지 않게 뗄 때까지 무시한다
# (#kdJ; view/move)
scoreboard players set #kd sk 4
scoreboard players set #kdT sk 0
scoreboard players set #kdJ sk 1
scoreboard players set @s dashInvT 15
function rlk:char/motion/go/kd_kip
function rlk:char/motion/control/lock
