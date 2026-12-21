# @s = player, from player/dash_go: the avatar's dodge motion (round W: the reference game's dodge set; build_player_beat.mjs).
# #dgMv cb 1 = the plain dodge with no direction held: a twist on the spot (clip dash, 6 ticks), 3 = with a direction held: a
# low lunge-step (clip dash_l, 10 ticks). Mannequin characters: the mannequin's own crouch pose while the body moves
# (player/dodge/crouch -> stand). The clip's yaw is locked and its basis turned to the dodge direction (player/dash_dir:
# dashUX / dashUZ, unit x 100). Round Y: the double dodge (#dgMv 2, char/motion/dash2) is removed.
# Round D: nothing while the death pose is held (char/motion/death).
execute if score @s dmOn matches 1 run return 0
execute if score #dgMv cb matches 3 run return run function rlk:char/motion/dash_l
execute if score #charN tmp matches 5 run function rlk:char/motion/start {char:"arle",clip:"dash"}
execute if score #charN tmp matches 3 run function rlk:char/motion/start {char:"skirk",clip:"dash"}
execute if score #charN tmp matches 6 run function rlk:char/motion/start {char:"navia",clip:"dash"}
execute if score #charN tmp matches 1 if entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:player/dodge/crouch
execute if score #charN tmp matches 4 if entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:player/dodge/crouch
execute if score #charN tmp matches 7 if entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:player/dodge/crouch
execute if score #charN tmp matches 8 if entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:player/dodge/crouch
execute unless data storage rlk:player_motion active{clip:"dash"} run return 0
execute store result storage rlk:player_motion face.dx double 0.01 run scoreboard players get @s dashUX
execute store result storage rlk:player_motion face.dz double 0.01 run scoreboard players get @s dashUZ
function rlk:char/motion/dash_face with storage rlk:player_motion face
