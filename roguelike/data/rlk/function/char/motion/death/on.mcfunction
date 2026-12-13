# Generated (build_player_beat.mjs; round D, lane DM). @s = player, from player/death/pose_on: the death motion starts on
# whatever the avatar is and its end pose is held until death/off. The clip runtime is switched off while the player is dead
# (char/motion/tick, player/tick: `dead` -> stop; the beat's end removes the stand-in rig), so the pose has a state of its own:
#   dmOn 1 (the player; #on dmOn = somebody holds a pose), dmT the frame shown (-1 until the end of the first tick), dmKind
#   which rig plays (1 arle/death, 2 arle/death_i, 3 skirk/death, 4 skirk/death_i, 5 navia/death, 9 the stand-in rig), dmChar its #charN
# and a driver of its own, death/run, re-scheduled every tick (it runs at the end of the server tick, after every tick function:
# a tp or a turn of the avatar in this tick is followed in this tick). pmActive / plActive stay 0, so the `dead` guards find
# nothing to stop; char/motion/tick, char/motion/start, beat/parry, beat/dodge and dash* return while dmOn is 1.
# Timeline (ticks after this call on the tick path): knees on the floor 12 (#dmKnee tmp), head dropped 22 (#dmHead tmp),
# end pose from 26 (#dmLen tmp). A second call while the pose is on only keeps the driver alive.
execute if score @s dmOn matches 1 run return run function rlk:char/motion/death/keep
scoreboard players set @s dmOn 1
scoreboard players set #on dmOn 1
scoreboard players set @s dmT -1
scoreboard players set @s dmChar -1
scoreboard players set @s dmKind 0
schedule function rlk:char/motion/death/run 1t
# no weapon glow, no body tint (a beat may be running)
function rlk:char/motion/beat/wglow_off
function rlk:char/motion/beat/tint_off
# no avatar (developer mode: the body is the player): nothing to pose - the clip state ends as on any lifecycle change; the
# driver builds the pose when an avatar appears
execute unless entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run return run function rlk:char/motion/cleanup
function rlk:char/motion/death/kind
# The heading the body shows now is kept: the avatar is turned to its rig (a clip may face the camera or a locked basis), and
# from here the rig faces as the avatar does.
execute as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:item_display,tag=rlk_pm_body,limit=1] run rotate @s ~ 0
execute as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @e[type=minecraft:item_display,tag=rlk_pl_body,limit=1] run rotate @s ~ 0
# Rig characters: the clip's own start - the running clip is released (its skill state ends as on any cancel), a two-tick blend
# from the shown pose into frame 0, the weapon in the hand - then the clip is taken out of the clip runtime (death/take).
execute if score @s dmKind matches 1 run function rlk:char/motion/clips/arle/death/start
execute if score @s dmKind matches 2 run function rlk:char/motion/clips/arle/death_i/start
execute if score @s dmKind matches 3 run function rlk:char/motion/clips/skirk/death/start
execute if score @s dmKind matches 4 run function rlk:char/motion/clips/skirk/death_i/start
execute if score @s dmKind matches 5 run function rlk:char/motion/clips/navia/death/start
execute if score @s dmKind matches 1..5 run function rlk:char/motion/death/take
# Mannequin characters: the stand-in rig, the mannequin hidden.
execute if score @s dmKind matches 9 run function rlk:char/motion/death/lite_on
execute rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_prd] run rotate @s ~ 0
function rlk:char/motion/ride/on
execute if score @s dmKind matches 1.. run function rlk:char/motion/hide_avatar
