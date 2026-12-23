# intro_end: 150 t, holds the last pose. @s = rig anchor.
execute if score @s hrRigT matches 151.. run return run scoreboard players set @s hrRigT 151
execute if score @s hrRigT matches ..94 run return run function rlk:boss/scarlet/rig/c/intro_end/b2/0_94
execute if score @s hrRigT matches ..143 run return run function rlk:boss/scarlet/rig/c/intro_end/b2/95_143
