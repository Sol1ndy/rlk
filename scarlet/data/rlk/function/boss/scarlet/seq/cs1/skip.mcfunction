# The CS1 skip (@s = the body; hr_design §3.2): the black falls; under it a line on screen and the petals go, she stands on her
# mark facing the actor with the sword sheathed, the hat on and the bottle gone (the state of tick 566), her clip is
# moved to tick 565 (the rig shows 566 at the next rig/tick: the clip keys every part there), her model put at the
# mark now (RIG_NOW), both cameras made anew on S10; seq/cs1/skipgo then sets #sq to 565. Line 15, line 16 and the
# slash follow.
function rlk:boss/scarlet/fx/hud/clear
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:20,out:6}
scoreboard players set @a[tag=player] hudHold 2
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/cs1/m/mark
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:cs1_under
function rlk:view/moon/home
function rlk:boss/scarlet/rig/look/sword/sheathed
function rlk:boss/scarlet/rig/look/hat/worn
function rlk:boss/scarlet/rig/look/scabbard/hip
function rlk:boss/scarlet/rig/look/props/none
function rlk:boss/scarlet/rig/look/face/smile
function rlk:boss/scarlet/rig/c/cs1/k/566
scoreboard players set @s hrRigT 565
execute unless score #sq_cx hr matches 1 run function rlk:mboss/cam/kill
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_sw]
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr]
execute unless score #sq_cx hr matches 1 if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
execute unless score #sq_cx hr matches 1 run tag @s remove rlk_hr_ghost
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-0.07 ^1.49 ^1.04
execute unless score #sq_cx hr matches 1 as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^-0.03 ^1.46 ^0.3
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute unless score #sq_cx hr matches 1 as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:boss/scarlet/seq/lib/camin
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^-0.07 ^1.49 ^1.04
execute unless score #sq_cx hr matches 1 as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/ar/clampw
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run rotate @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] facing ^-0.03 ^1.46 ^0.3
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute unless score #sq_cx hr matches 1 as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run function rlk:boss/scarlet/seq/lib/camin
execute unless score #sq_cx hr matches 1 run scoreboard players set #mbCamId mb 2
