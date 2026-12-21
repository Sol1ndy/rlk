# @s = player: a new stand-in rig at the avatar. The mannequin gets its weapon back first (the stand-in copies it; a hidden
# mannequin holds nothing), as lite/stop does.
item replace entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] weapon.mainhand from entity @s hotbar.0
function rlk:view/av_unwrap
execute if score #charN tmp matches 1 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:char/motion/lite/spawn_lumine
