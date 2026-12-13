# @s = player, once per game tick while the pose is on (death/run: the end of the server tick).
execute unless entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run return run function rlk:char/motion/death/gone
scoreboard players set #dmB tmp 0
execute unless score @s dmChar = #charN tmp run scoreboard players set #dmB tmp 1
execute if score @s dmKind matches 1..5 unless entity @e[type=minecraft:item_display,tag=rlk_pm,limit=1] run scoreboard players set #dmB tmp 1
execute if score @s dmKind matches 9 unless entity @e[type=minecraft:item_display,tag=rlk_pl,limit=1] run scoreboard players set #dmB tmp 1
execute if score #dmB tmp matches 1 run function rlk:char/motion/death/build
execute if score @s dmT matches ..25 run function rlk:char/motion/death/step
# held: the mannequin stays hidden, the rig faces as the avatar does and rides it (ride/late: off it while the avatar is shrunk
# or crouched, on it again after)
execute if score @s dmKind matches 1.. run function rlk:char/motion/hide_avatar
execute rotated as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_prd] run rotate @s ~ 0
function rlk:char/motion/ride/late
