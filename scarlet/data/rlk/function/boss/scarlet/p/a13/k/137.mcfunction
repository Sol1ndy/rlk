# A13 pattern tick 137.
function rlk:boss/scarlet/g/st/side
function rlk:boss/scarlet/rig/play/g_run
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.95 ~ run function rlk:boss/scarlet/fx/p/ghost_in
function rlk:boss/scarlet/g/cut/make {s:151,t:14,dmg:37,kb:0,n:1}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a13","rlk_hr_trr","rlk_hr_tro","rlk_hr_trb","rlk_hr_tr_a13b138"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.5726f,0.9834f,-0.1388f],left_rotation:[-0.524f,0.7433f,-0.1369f,0.3926f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_127,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_127,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
scoreboard players set #sw_o hr 1
function rlk:boss/scarlet/rig/look/form/fade3
