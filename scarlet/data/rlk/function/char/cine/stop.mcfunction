# Any executor, no position: the actor gone, the avatar's rig in view again. Does nothing when there is no actor; the framework's
# camera release and every exit path of a sequence call it.
function rlk:char/cine/clear
execute as @e[type=minecraft:item_display,tag=rlk_pm,tag=rlk_cine_hid] run data merge entity @s {view_range:1.5f}
execute if entity @e[tag=rlk_av,tag=rlk_cine_hid,limit=1] run effect clear @e[tag=rlk_av,limit=1] minecraft:invisibility
tag @e[tag=rlk_cine_hid] remove rlk_cine_hid
data remove storage rlk:cine sp
data remove storage rlk:cine face
scoreboard objectives remove cine
