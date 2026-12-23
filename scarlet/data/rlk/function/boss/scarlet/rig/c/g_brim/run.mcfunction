# g_brim: 14 t, loops 6-14. @s = rig anchor.
execute if score @s hrRigT matches 14.. run scoreboard players set @s hrRigT 6
execute if score @s hrRigT matches ..6 run return run function rlk:boss/scarlet/rig/c/g_brim/b/0_6
execute if score @s hrRigT matches ..12 run return run function rlk:boss/scarlet/rig/c/g_brim/b/7_12
