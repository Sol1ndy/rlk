# MX pattern tick 4
function rlk:boss/scarlet/fx/follow_on
function rlk:boss/scarlet/rig/anchor/hand_r
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/star4
function rlk:boss/scarlet/fx/follow_off
function rlk:boss/scarlet/rig/outline {c:15311103,t:8,s:95}
execute at @s run function rlk:boss/scarlet/fx/snd/a9_star
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_mx","rlk_hr_trr","rlk_hr_tro","rlk_hr_trb","rlk_hr_tr_mxb5"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.8478f,0.7199f,-0.3268f],left_rotation:[0.1797f,-0.8003f,0.2817f,-0.4978f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band_v","minecraft:custom_model_data":{colors:[16776700]}}}}
scoreboard players set #sw_o hr 1
