function rlk:char/motion/loco/context
execute unless entity @e[tag=rlk_pm] at @e[tag=rlk_av,limit=1] run function rlk:char/motion/loco/ensure
function rlk:char/motion/hide_avatar
# Follow the smoothed body heading, including sideways and backward travel. Round Z (lane ZV): the position is the
# avatar's own - the rig rides it (ride/on) - so only the yaw is set.
execute rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_pm] run rotate @s ~ 0
function rlk:char/motion/loco/weapon
execute unless score @s pmLocMode = @s pmWantMode run return run function rlk:char/motion/loco/begin
execute if score @s pmSheath matches 1 unless score @s pmLocS matches 1 run return run function rlk:char/motion/loco/begin
execute unless score @s pmSheath matches 1 unless score @s pmLocS matches 0 run return run function rlk:char/motion/loco/begin
# The displayed attach must be the cycle's: a clip released without finish may leave the weapon on the back or
# floating, and begin snaps it instead of letting the frames glide it across the change.
execute unless score @s pmWAt = @s pmLocS run return run function rlk:char/motion/loco/begin
execute if score @s pmBlend matches 1.. run return run scoreboard players remove @s pmBlend 1
scoreboard players set #pmInterp tmp 99
scoreboard players operation #pmInterp tmp += @s pmLocSpeed
scoreboard players operation #pmInterp tmp /= @s pmLocSpeed
execute store result storage rlk:player_motion loco.step int 1 run scoreboard players get #pmInterp tmp
scoreboard players operation @s pmLocAcc += @s pmLocSpeed
execute if score @s pmLocAcc matches 100.. run function rlk:char/motion/loco/advance
