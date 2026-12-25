# @s = body: the break. The pattern goes (hazards, locks, the ghost state, the blade look; an airborne body is put
# on the floor), the gauge stays, the queued reactions go (core/trig0); clip grog_in (12 t: the guard is smashed
# open, she falls onto her back).
# 스킬의 타가 균형까지 깼으면 패턴은 스킬이 끊은 것으로 치운다(예고 카드까지). 넉다운으로 날아가거나 누워 있었으면 다시 넘어지지 않고 이어 간다(도는 패턴이
# 없으므로 치울 것도 없다: core/cancel_pat0 은 날아가는 걸음을 멈춘다). 넉다운시키는 타가 깼으면 그로기도 날아가며 시작한다: 다 떨어진 뒤의 길이는 같다.
scoreboard players operation #t5 hr = #skd hr
execute if score #skc hr matches 1 if score #pat hr matches 1.. run function rlk:boss/scarlet/core/skc/cut
scoreboard players set #skf hr 0
execute unless score #kd hr matches 1.. run function rlk:boss/scarlet/core/cancel_pat0
scoreboard players set #ai_fl hr 0
function rlk:boss/scarlet/core/trig0
execute if score #kd hr matches 1.. run return run function rlk:boss/scarlet/core/kd/grog
execute if score #t5 hr matches 1.. run scoreboard players set @s grgT 114
execute if score #t5 hr matches 1.. run return run function rlk:boss/scarlet/core/kd/throw
function rlk:boss/scarlet/rig/play/grog_in
