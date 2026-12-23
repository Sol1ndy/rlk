# 일어섰다(@s = 몸): 그로기 뒤와 같은 12틱의 쉼 뒤에 다시 싸운다. 240틱 동안은 넉다운에도 끊기기만 한다. 시험의 멈춤(#lock)
# 에서는 쉼이 돌지 않으므로 걷는 클립 대신 서 있는다.
scoreboard players set #kd hr 0
scoreboard players set #kdRe hr 240
function rlk:boss/scarlet/core/trig0
function rlk:boss/scarlet/ai/rec_start
scoreboard players set #rec hr 12
execute if score #lock hr matches 1 if score #ph hr matches 1 run function rlk:boss/scarlet/rig/play/idle
execute if score #lock hr matches 1 if score #ph hr matches 7 run function rlk:boss/scarlet/rig/play/idle2
