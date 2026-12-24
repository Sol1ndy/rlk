# The intro skip (@s = the body; hr_design §3.1, v_brief VC 8): the black falls; under it the intro is cleared (a line on
# screen, the wind, the rock and the props, a move in progress, the petal), she stands at f 6.5 facing the actor (the
# landing's place) and her model with her (RIG_NOW: the rig's own follow runs in the tick's stale position, so without
# it she stayed on the rock until the fight began), both cameras are made anew on I18; seq/intro/skipgo then sets #sq to
# 1289 and the next tick plays intro_end from its tick 0. The actor shows its tick 1290 by itself (#cavT cine follows
# #sq). Line 11 (while it has a text) is typed under the black until that has faded.
function rlk:boss/scarlet/fx/hud/clear
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:20,out:6}
stopsound @a[tag=player] * minecraft:item.elytra.flying
scoreboard players set @a[tag=player] hudHold 2
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:text_display,tag=rlk_hr_in]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:15,block:13}}
execute as @a[tag=player] run function rlk:view/post/clear
function rlk:boss/scarlet/seq/intro/m/set_skip
function rlk:mboss/mv/stop
execute positioned 884.0 201 5.0 run kill @e[type=minecraft:item_display,tag=rlk_hr_deco,distance=..1]
function rlk:boss/scarlet/rig/look/props/none
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^6.5 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
execute unless score #sq_cx hr matches 1 run function rlk:mboss/cam/kill
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_sw]
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr]
execute unless score #sq_cx hr matches 1 if score @s hrRigForm matches 1.. run function rlk:boss/scarlet/rig/look/form/normal
execute unless score #sq_cx hr matches 1 run tag @s remove rlk_hr_ghost
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0.06 ^1.02 ^5.7 facing ^0 ^1.24 ^6.5
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] ^0.06 ^1.02 ^5.7 facing ^0 ^1.24 ^6.5
execute unless score #sq_cx hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
execute unless score #sq_cx hr matches 1 run kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute unless score #sq_cx hr matches 1 run scoreboard players set #mbCamId mb 1
