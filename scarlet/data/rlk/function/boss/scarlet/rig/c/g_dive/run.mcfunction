# g_dive: 22 t, holds the last pose. @s = rig anchor.
execute if score @s hrRigT matches 23.. run return run scoreboard players set @s hrRigT 23
execute if score @s hrRigT matches ..7 run return run function rlk:boss/scarlet/rig/c/g_dive/b/0_7
execute if score @s hrRigT matches ..15 run return run function rlk:boss/scarlet/rig/c/g_dive/b/8_15
execute if score @s hrRigT matches ..21 run return run function rlk:boss/scarlet/rig/c/g_dive/b/16_21
