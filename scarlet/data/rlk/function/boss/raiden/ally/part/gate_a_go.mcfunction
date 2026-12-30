# 서 있던 자리에서
scoreboard players set #alG rdm 1
scoreboard players set #alS rdm 1
scoreboard players set #alP rdm 0
scoreboard players set #alSt rdm 8
scoreboard players set #alC rdm 0
data merge entity 524c4b4d-4852-4400-8000-000000000040 {view_range:0f}
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_gate_a
