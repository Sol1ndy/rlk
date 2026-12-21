# @s = player (death/tick): the rig of the pose is missing (a lifecycle cleanup - char/motion/stop, a reload, a new avatar)
# or belongs to another character: built again at the current frame.
kill @e[tag=rlk_pm]
kill @e[tag=rlk_pm_basis]
kill @e[tag=rlk_pl]
kill @e[tag=rlk_pl_basis]
function rlk:char/motion/death/kind
execute if score @s dmKind matches 9 run function rlk:char/motion/death/lite_new
function rlk:char/motion/death/frame
