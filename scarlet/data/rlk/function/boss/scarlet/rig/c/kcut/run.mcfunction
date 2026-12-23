# kcut: 50 t, holds the last pose. @s = rig anchor.
execute if score @s hrRigT matches 51.. run return run scoreboard players set @s hrRigT 51
execute if score @s hrRigT matches ..7 run return run function rlk:boss/scarlet/rig/c/kcut/b/0_7
execute if score @s hrRigT matches ..15 run return run function rlk:boss/scarlet/rig/c/kcut/b/8_15
execute if score @s hrRigT matches ..23 run return run function rlk:boss/scarlet/rig/c/kcut/b/16_23
execute if score @s hrRigT matches ..31 run return run function rlk:boss/scarlet/rig/c/kcut/b/24_31
execute if score @s hrRigT matches ..39 run return run function rlk:boss/scarlet/rig/c/kcut/b/32_39
execute if score @s hrRigT matches ..48 run return run function rlk:boss/scarlet/rig/c/kcut/b/41_48
