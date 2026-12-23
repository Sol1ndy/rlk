# 이 틱에 스킬에 맞았다(@s = 몸): 도는 패턴을 끊고 비틀거린다(쉬는 중이면 비틀거리기만). 넉다운이면 넘어진다: 체력이 바닥(#fl)에 닿았거나
# 일어난 지 얼마 안 됐으면(#kdRe) 끊기만 한다. 1 · 2페이즈의 싸움에서만(장면 · 등장 다시 보기에서는 아무 일도 없다).
# ai/rec_start 가 클립과 #rec · #ai_fl 을 새로 정하므로 그 뒤에 덮어쓴다. 비틀거리는 클립은 맨 끝: 앞의 취소가 도는 클립을 다시 트는 패턴이 있다(q).
scoreboard players operation #t5 hr = #skd hr
function rlk:boss/scarlet/core/trig0
execute unless score #ph hr matches 1 unless score #ph hr matches 7 run return 0
execute if score #rp hr matches 1.. run return 0
execute if score #inv hr matches 1.. run return 0
execute if score #t5 hr matches 1 if score #fl hr matches 0 unless score #kdRe hr matches 1.. run return run function rlk:boss/scarlet/core/kd/start
execute if score #pat hr matches 1.. run function rlk:boss/scarlet/core/skc/cut
scoreboard players set #ai_nx hr 0
function rlk:boss/scarlet/ai/rec_start
execute if score #rec hr matches ..23 run scoreboard players set #rec hr 24
scoreboard players set #ai_fl hr 14
function rlk:boss/scarlet/rig/play/flinch
