# 넉다운의 한 틱(@s = 몸; core/state 에서 페이즈의 틱 대신): 날아가 떨어짐 26틱 -> 누움 -> 남은 20틱에 차고 일어남. 맞을 수 있다. 끊기기 직전에 들어간
# 제 타격의 사건은 평소대로 읽는다(core/ev). 누운 사이에 체력이 바닥에 닿으면 바로 일어난다: 다음 결정에서 장면으로 넘어간다.
scoreboard players remove #kd hr 1
function rlk:boss/scarlet/core/ev
execute if score #kdm hr matches 1.. run function rlk:boss/scarlet/core/kd/path
execute if score #fl hr matches 1.. if score #kd hr matches 21..68 run scoreboard players set #kd hr 20
execute if score #kd hr matches 68 run function rlk:boss/scarlet/core/kd/lie
execute if score #kd hr matches 20 run function rlk:boss/scarlet/rig/play/kipup
execute if score #kd hr matches ..0 run function rlk:boss/scarlet/core/kd/end
