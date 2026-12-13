# @s = player (death/tick): the rig of the pose is missing (a lifecycle cleanup - char/motion/stop, a reload, a new avatar)
# or belongs to another character: built again at the current frame.
kill @e[tag=rlk_pm]
kill @e[tag=rlk_pm_basis]
kill @e[tag=rlk_pl]
kill @e[tag=rlk_pl_basis]
function rlk:char/motion/death/kind
execute if score @s dmKind matches 1 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 run function rlk:char/motion/clips/arle/death/spawn
execute if score @s dmKind matches 2 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 run function rlk:char/motion/clips/arle/death_i/spawn
execute if score @s dmKind matches 3 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 run function rlk:char/motion/clips/skirk/death/spawn
execute if score @s dmKind matches 4 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 run function rlk:char/motion/clips/skirk/death_i/spawn
execute if score @s dmKind matches 5 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 run function rlk:char/motion/clips/navia/death/spawn
execute if score @s dmKind matches 9 run function rlk:char/motion/death/lite_new
function rlk:char/motion/death/frame
