# @s = body: the break. The pattern goes (hazards, locks, the ghost state, the blade look; an airborne body is put
# on the floor), the gauge stays, the queued reactions go (core/trig0); clip grog_in (12 t: the guard is smashed
# open, she falls onto her back).
# 스킬의 타가 균형까지 깼으면 패턴은 스킬이 끊은 것으로 치운다(예고 카드까지). 넉다운으로 누워 있었으면 다시 넘어지지 않고 이어 간다.
execute if score #skc hr matches 1 if score #pat hr matches 1.. run function rlk:boss/scarlet/core/skc/cut
scoreboard players set #skf hr 0
function rlk:boss/scarlet/core/cancel_pat0
scoreboard players set #ai_fl hr 0
function rlk:boss/scarlet/core/trig0
execute if score #kd hr matches 1.. run return run function rlk:boss/scarlet/core/kd/grog
function rlk:boss/scarlet/rig/play/grog_in
