# Start clip ult now (tick 0 applied immediately). @s = rig anchor.
scoreboard players set #gl hrRigT 0
execute if score @s hrRigC matches 3 if score @s hrRigT matches 3.. run scoreboard players set #gl hrRigT 1
execute if score @s hrRigC matches 18 if score @s hrRigT matches ..54 run scoreboard players set #gl hrRigT 2
execute if score @s hrRigC matches 18 if score @s hrRigT matches 55.. run scoreboard players set #gl hrRigT 3
scoreboard players set @s hrRigC 19
scoreboard players set @s hrRigT 0
function rlk:boss/scarlet/rig/c/ult/k/0
