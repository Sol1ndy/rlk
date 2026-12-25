# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).
# Start (@s = the body, at it; #sq hr = 0).
function rlk:boss/scarlet/seq/ending/m/stage
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^-1.5 run function rlk:field/reeds/mow
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/lie
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
kill @e[type=minecraft:item_display,tag=rlk_hr_sw]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr]
execute if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
tag @s remove rlk_hr_ghost
scoreboard players set #sq_seam hr 1
execute unless entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run scoreboard players set #sq_seam hr 0
execute unless entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run scoreboard players set #sq_seam hr 0
execute if score #sq_seam hr matches 0 run function rlk:boss/scarlet/seq/ending/m/cams
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"ending"}
function rlk:boss/scarlet/rig/play/ending
scoreboard players set #sqdone hr 0
scoreboard players set #sq_h hr 0
scoreboard players set #mbCamN mb 0
scoreboard players set #sq_skd hr 0
scoreboard players set @a[tag=player] hudHold 2
title @a[tag=player] actionbar ""
function rlk:boss/scarlet/seq/ending/lock
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:tilt_open
kill @e[type=minecraft:text_display,tag=dmgText]
execute if score #sq_seam hr matches 0 run function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:2,out:1}
function rlk:view/moon/set {x:930.45d,y:223.88d,z:15.94d,s:1.185}
execute positioned 930.45 223.88 15.94 rotated 138.87 -3.27 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 930.45 223.88 15.94 rotated 138.87 -3.27 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
