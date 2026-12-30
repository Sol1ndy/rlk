# al_stand: 64 t, loops 0-64. @s = rig anchor.
execute if score @s hrRigT matches 64.. run scoreboard players set @s hrRigT 0
execute if score @s hrRigT matches ..22 run return run function rlk:boss/scarlet/rig/c/al_stand/b/0_22
execute if score @s hrRigT matches ..30 run return run function rlk:boss/scarlet/rig/c/al_stand/b/23_30
execute if score @s hrRigT matches ..42 run return run function rlk:boss/scarlet/rig/c/al_stand/b/31_42
execute if score @s hrRigT matches ..59 run return run function rlk:boss/scarlet/rig/c/al_stand/b/43_59
