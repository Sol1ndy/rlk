# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-720, skippable 40-560 -> 566.
# Start (@s = the body, at it; #sq hr = 0).
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
summon minecraft:marker 875.5 201 8.0 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_stage"],Rotation:[-90f,0f]}
execute as @a[tag=player,limit=1] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @s ~ ~ ~ ~ 0
execute as @a[tag=player,limit=1] run function rlk:view/sync
scoreboard players set #mbNoLeash mb 1
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/cs1/m/mark
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:mboss/cam/kill
kill @e[type=minecraft:item_display,tag=rlk_hr_sw]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr]
execute if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
tag @s remove rlk_hr_ghost
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-6.6 ^1.25 ^4.2
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:boss/scarlet/seq/lib/over
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^0 ^1.35 ^4.5
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:boss/scarlet/seq/lib/camin
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-1.32 ^1.38 ^1.22
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:boss/scarlet/seq/lib/over
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^0 ^1.46 ^1.02
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run function rlk:boss/scarlet/seq/lib/camin
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"cs1"}
function rlk:boss/scarlet/rig/play/cs1
scoreboard players set #sqdone hr 0
scoreboard players set #sq_h hr 0
scoreboard players set #mbCamN mb 0
scoreboard players set #sq_sk hr 0
scoreboard players set #sq_skd hr 0
scoreboard players set #sq_skn hr 0
scoreboard players set #skip hr -1
scoreboard players set @a[tag=player] hudHold 2
title @a[tag=player] actionbar ""
function rlk:boss/scarlet/seq/cs1/lock
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:cs1_close
function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:2,out:2}
playsound minecraft:entity.generic.explode hostile @a[tag=player] ~ ~ ~ 0.3 1.4 0.1
posteffect add @a[tag=player,limit=1] rlk:cs1_clash
posteffect add @a[tag=player,limit=1] rlk:cs1_under
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:lens_wide
posteffect add @a[tag=player,limit=1] rlk:cs1_petal
posteffect add @a[tag=player,limit=1] rlk:cs1_cut
