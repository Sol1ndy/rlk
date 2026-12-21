# Generated (build_player_beat.mjs; round D, lane DM). @s = player, from player/death/pose_off: the pose ends and the avatar
# is as after any lifecycle reset (char/motion/stop: rig gone, clip and gait state cleared, weapon sheathed, the mannequin
# shown with its weapon; lite/stop: the stand-in rig gone) - the gait rig of a rig character stands again from the next
# char/motion/tick. Nothing when no pose is on.
execute unless score @s dmOn matches 1 run return 0
scoreboard players set @s dmOn 0
scoreboard players set #on dmOn 0
scoreboard players set @s dmT 0
scoreboard players set @s dmKind 0
scoreboard players set @s dmChar 0
schedule clear rlk:char/motion/death/run
function rlk:char/motion/stop
function rlk:char/motion/lite/stop
