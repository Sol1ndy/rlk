# kipup: 20 t, holds the last pose. @s = rig anchor.
execute if score @s hrRigT matches 21.. run return run scoreboard players set @s hrRigT 21
execute if score @s hrRigT matches ..6 run return run function rlk:boss/scarlet/rig/c/kipup/b/0_6
execute if score @s hrRigT matches ..13 run return run function rlk:boss/scarlet/rig/c/kipup/b/7_13
execute if score @s hrRigT matches ..20 run return run function rlk:boss/scarlet/rig/c/kipup/b/14_20
