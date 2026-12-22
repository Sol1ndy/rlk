# Internal, every tick while the actor stands: the avatar's rig (the displays rlk_pm: char/motion) out of view until stop. The
# avatar itself shows nothing (a transparent skin, empty hands: view/spawn2) but its shadow: invisible, 1 s at a time (it comes back by
# itself if the ticks stop).
effect give @e[tag=rlk_av,limit=1] minecraft:invisibility 1 0 true
tag @e[tag=rlk_av,limit=1] add rlk_cine_hid
execute as @e[type=minecraft:item_display,tag=rlk_pm,tag=!rlk_cine_hid] run function rlk:char/cine/hide_one
