# Start clip backstep now (tick 0 applied immediately). @s = rig anchor.
scoreboard players set #gl hrRigT 0
execute if score @s hrRigC matches 3 if score @s hrRigT matches 3.. run scoreboard players set #gl hrRigT 1
scoreboard players set @s hrRigC 6
scoreboard players set @s hrRigT 0
function rlk:boss/scarlet/rig/c/backstep/k/0
