# The 5 % instant death (ULT5_LETHAL true; @s = the player): all current HP as the hit (the number, physical), curHealth
# 0, player/die. It bypasses mboss/hurt (i-frames and parries are ignored); the death ends in player/hook_respawn.
scoreboard players operation #hurtDmg tmp = @s curHealth
scoreboard players set #elem tmp 0
function rlk:player/hurt_do
scoreboard players set @s curHealth 0
function rlk:player/die
