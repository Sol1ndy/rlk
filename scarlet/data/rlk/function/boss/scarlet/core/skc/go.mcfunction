# 이 틱에 스킬에 맞았다(@s = 몸): 도는 패턴을 끊고 비틀거린다(쉬는 중이면 비틀거리기만). 넉다운이면 넘어진다: 체력이 바닥(#fl)에 닿았거나
# 일어난 지 얼마 안 됐으면(#kdRe) 끊기만 한다. 강제 넉다운(#skd 2)은 #kdRe 를 보지 않는다. 1 · 2페이즈의 싸움에서만(장면 · 등장 다시 보기에서는
# 아무 일도 없다). 넉다운 중이면 강제 넉다운만 여기에 온다(on_hit).
# 균형이 깨졌는데 아직 그로기가 시작되지 못한 틱(rlk_bal_pend: 공중 · 일어나는 중)에도 넘어진다: 다음에 되는 틱에 그 자세에서 그로기가 이어받는다
# (bal_on -> core/kd/grog). 그 틱에 시작했으면 bal_on 이 #skc 를 이미 지웠으므로 여기에 오지 않는다: 언제나 균형이 이긴다.
# ai/rec_start 가 클립과 #rec · #ai_fl 을 새로 정하므로 그 뒤에 덮어쓴다. 비틀거리는 클립은 맨 끝: 앞의 취소가 도는 클립을 다시 트는 패턴이 있다(q).
scoreboard players operation #t5 hr = #skd hr
function rlk:boss/scarlet/core/trig0
execute unless score #ph hr matches 1 unless score #ph hr matches 7 run return 0
execute if score #rp hr matches 1.. run return 0
execute if score #inv hr matches 1.. run return 0
execute if score #kd hr matches 1.. run return run function rlk:boss/scarlet/core/kd/again
execute if score #t5 hr matches 2.. if score #fl hr matches 0 run return run function rlk:boss/scarlet/core/kd/start
execute if score #t5 hr matches 1 if score #fl hr matches 0 unless score #kdRe hr matches 1.. run return run function rlk:boss/scarlet/core/kd/start
execute if score #id sk matches 8 if score #pat hr matches 0 if score #ai_fl hr matches 1.. if score @s hrRigC matches 7 if score @s hrRigT matches ..3 run return run function rlk:boss/scarlet/core/skc/more
execute if score #pat hr matches 1.. run function rlk:boss/scarlet/core/skc/cut
scoreboard players set #ai_nx hr 0
function rlk:boss/scarlet/ai/rec_start
execute if score #rec hr matches ..23 run scoreboard players set #rec hr 24
scoreboard players set #ai_fl hr 14
function rlk:boss/scarlet/rig/play/flinch
