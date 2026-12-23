# A13 pattern tick 137.
function rlk:boss/scarlet/g/st/side
function rlk:boss/scarlet/rig/play/g_run
function rlk:boss/scarlet/g/spot/d4
function rlk:mboss/mv/stop
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gsp,limit=1] run tp @s ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_hr_gsp]
function rlk:mboss/mv/face
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.8 ~ run function rlk:boss/scarlet/fx/p/ghost_burst
function rlk:boss/scarlet/g/cut/make {s:151,t:14,dmg:37,kb:0,n:1}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a13","rlk_hr_trr","rlk_hr_tro","rlk_hr_trb","rlk_hr_tr_a13b138"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.5726f,0.9834f,-0.1388f],left_rotation:[-0.524f,0.7433f,-0.1369f,0.3926f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
scoreboard players set #sw_o hr 1
