# ending: the timeline at #sq 378 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_full
posteffect remove @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:talk_soft1
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/reeds
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
execute as @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run tp @s ~ ~ ~ ~ 0
execute at @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_cine_part] ~ ~ ~ ~ 0
function rlk:view/moon/home
