# 조금 처졌을 때의 잰걸음 (@s = 표식, at 이번 틱의 자리에서 볼 쪽; flow/cp/walk): 네 틱에 다섯 틱의 걸음
function rlk:flow/cp/step
scoreboard players add #cpJ fl 1
execute if score #cpJ fl matches ..3 run return 0
scoreboard players set #cpJ fl 0
scoreboard players add @s hrRigT 1
function rlk:boss/scarlet/rig/c/op_walk/run
execute unless score @s hrRigT matches 1..5 unless score @s hrRigT matches 7..11 unless score @s hrRigT matches 13.. run function rlk:flow/cp/foot
