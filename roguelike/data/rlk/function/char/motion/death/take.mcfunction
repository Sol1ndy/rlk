# @s = player, right after the death clip's start: the clip belongs to death/run, not to the clip runtime (which stops
# every clip of a dead player) - no active clip, no "rig shown" flag for char/motion/cleanup to act on.
scoreboard players set @s pmActive 0
scoreboard players set @s pmVisible 0
scoreboard players set #pmSnapW tmp 0
data remove storage rlk:player_motion active
