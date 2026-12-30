# 내려서던 틱에 패턴의 클립으로 넘어간다(@s = 표식)
execute if score #alP rdm matches 1 run function rlk:boss/scarlet/rig/play/al_gate_a
execute if score #alP rdm matches 2 run function rlk:boss/scarlet/rig/play/al_gate_b
execute if score #alP rdm matches 3 run function rlk:boss/scarlet/rig/play/al_round
scoreboard players set @s hrRigT 10
scoreboard players set #alP rdm 0
scoreboard players set #alC rdm 0
scoreboard players set #alSt rdm 8
data merge entity 524c4b4d-4852-4400-8000-000000000040 {view_range:0f}
