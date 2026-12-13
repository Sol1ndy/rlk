# @s = player: a new stand-in rig at the avatar. The mannequin gets its weapon back first (the stand-in copies it; a hidden
# mannequin holds nothing), as lite/stop does.
item replace entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] weapon.mainhand from entity @s hotbar.0
function rlk:view/av_unwrap
execute if score #charN tmp matches 7..8 run item replace entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] weapon.mainhand with minecraft:air
execute if score #charN tmp matches 1 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:char/motion/lite/spawn_lumine
execute if score #charN tmp matches 4 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:char/motion/lite/spawn_clorinde
execute if score #charN tmp matches 7 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:char/motion/lite/spawn_ronova
execute if score #charN tmp matches 8 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:char/motion/lite/spawn_nefer
