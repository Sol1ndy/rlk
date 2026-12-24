# Q (@s = the body): the hidden rig again, now (nothing ticks it while the fight stands still), in the pose of the tick it stopped at
# (state/normal alone starts the clip again from its tick 0).
function rlk:boss/scarlet/rig/state/normal
scoreboard players operation @s hrRigT = #pt hr
scoreboard players remove @s hrRigT 22
execute at @s run function rlk:boss/scarlet/rig/tick
