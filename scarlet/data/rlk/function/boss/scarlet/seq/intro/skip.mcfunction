# CS0 intro (hr_design §3.1): 16 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): 마지막 부분(#sq 1758 부터)의 바로 앞 틱의 모습을 한 번에 세운다. 다음 틱부터는 시간표가 여느 때처럼 이어진다.
function rlk:boss/scarlet/seq/lib/land
scoreboard players set #sq hr 1757
stopsound @a[tag=player] * minecraft:item.elytra.flying
kill @e[type=minecraft:item_display,tag=rlk_hr_sqp]
kill @e[type=minecraft:text_display,tag=rlk_hr_in]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:15,block:13}}
function rlk:field/cards/moon_normal
function rlk:field/cards/moon_bright
execute positioned 884.0 201 5.0 run kill @e[type=minecraft:item_display,tag=rlk_hr_deco,distance=..1]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^6.5 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:8,block:0}}
summon minecraft:text_display 897.633 201.001 3.012 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_202","rlk_hr_in_s1758"],Rotation:[7.11f,0f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue219",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[9f,9f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 872.266 201.001 0.851 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_201","rlk_hr_in_s1758"],Rotation:[7.11f,0f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue219",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[8.6f,8.6f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 899.469 201.001 7.252 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_204","rlk_hr_in_s1758"],Rotation:[7.11f,0f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue204",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[9.6f,9.6f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 868.985 201.001 3.451 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_203","rlk_hr_in_s1758"],Rotation:[7.11f,0f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue204",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[9.6f,9.6f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 889.379 201.001 8.001 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_206","rlk_hr_in_s1758"],Rotation:[7.11f,0f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue217",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2.8f,2.8f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 877.736 201.001 6.548 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_205","rlk_hr_in_s1758"],Rotation:[7.11f,0f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue217",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2.8f,2.8f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 885.030 203.077 12.898 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_207","rlk_hr_in_s1758"],Rotation:[11.69f,6.19f],teleport_duration:0,background:0,text_opacity:-6b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue211",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[14.62f,8.6f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 889.447 203.628 14.079 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_208","rlk_hr_in_s1758"],Rotation:[11.69f,6.19f],teleport_duration:0,background:0,text_opacity:-56b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue213",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[7.5f,7.5f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 877.665 203.628 11.641 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_209","rlk_hr_in_s1758"],Rotation:[11.69f,6.19f],teleport_duration:0,background:0,text_opacity:-86b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue213",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[6f,6f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 893.532 203.553 15.327 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_210","rlk_hr_in_s1758"],Rotation:[11.69f,6.19f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue218",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3f,3f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 890.216 202.990 14.784 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_212","rlk_hr_in_s1758"],Rotation:[11.69f,6.19f],teleport_duration:0,background:0,text_opacity:-56b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue20c",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[6.4f,6.4f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 875.280 202.990 11.693 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1822","rlk_hr_in_211","rlk_hr_in_s1758"],Rotation:[11.69f,6.19f],teleport_duration:0,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue20b",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[7f,7f,1f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:text_display 882.002 202.212 19.731 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1820","rlk_hr_in_200","rlk_hr_in_s1758"],Rotation:[11.82f,-2.3f],teleport_duration:2,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue215",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,-0.02618f,0.99966f],scale:[0.4742f,0.327f,1f],right_rotation:[0f,0f,0f,1f]}}
function rlk:boss/scarlet/rig/look/props/none
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/rig/play/intro
scoreboard players set @s hrRigT 1757
data merge entity 524c4b4d-4852-4400-8000-000000000000 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.5054f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-000000000001 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.6929f,0f],left_rotation:[0.20466f,-0.06199f,-0.04026f,0.97604f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000002 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.02993f,1.20646f,0.22754f],left_rotation:[0.36755f,-0.03479f,0.0243f,0.92904f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000003 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.02993f,1.20646f,0.22754f],left_rotation:[0.36755f,-0.03479f,0.0243f,0.92904f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000004 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000005 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000006 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000007 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000008 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.31672f,1.12807f,0.14104f],left_rotation:[0.45759f,-0.2678f,0.7629f,-0.36998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000009 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.39657f,1.27377f,0.32784f],left_rotation:[0.49266f,-0.34359f,0.7319f,-0.3218f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.36327f,1.0566f,0.2129f],left_rotation:[0.28945f,-0.28323f,0.1859f,0.89524f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.48747f,0.86577f,0.10967f],left_rotation:[-0.13546f,-0.3362f,0.04178f,0.93106f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.125f,0.5054f,0f],left_rotation:[-0.27405f,-0.00365f,-0.19048f,0.94266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-00000000000d {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.26042f,0.21394f,0.19323f],left_rotation:[0.67256f,-0.1659f,-0.09366f,0.7151f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-00000000000e {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.125f,0.5054f,0f],left_rotation:[-0.62617f,-0.01296f,0.10947f,0.77185f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000000f {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.18228f,0.43346f,0.36355f],left_rotation:[0.23476f,0.07924f,0.07663f,0.96578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-000000000010 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000011 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000012 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000013 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0.76563f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000014 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.26f,0.5954f,0.1f],left_rotation:[-0.03999f,-0.00424f,0.1053f,0.99363f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-000000000015 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.00827f,1.59992f,0.5954f],left_rotation:[0.36755f,-0.03479f,0.0243f,0.92904f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-000000000016 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,1.5125f,0.53355f],left_rotation:[0.20913f,-0.04028f,0.01705f,0.97691f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000017 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.14799f,0.60179f,0.17194f],left_rotation:[-0.85693f,0.13759f,-0.29506f,-0.39959f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000018 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.14799f,0.60179f,0.17194f],left_rotation:[-0.85693f,0.13759f,-0.29506f,-0.39959f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-000000000019 {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.6954f,0.18f],left_rotation:[-0.81035f,0.13629f,0.21672f,0.52706f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-00000000001a {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.25f,0.6954f,0.18f],left_rotation:[-0.81035f,0.13629f,0.21672f,0.52706f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]},PortalCooldown:1758}
data merge entity 524c4b4d-4852-4400-8000-00000000001b {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-0.42017f,0.24198f,-0.15017f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
data merge entity 524c4b4d-4852-4400-8000-00000000001c {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0.42112f,0.24731f,-0.15305f],left_rotation:[0.00095f,-0.16713f,-0.00358f,0.98593f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
function rlk:boss/scarlet/rig/m/forearm_l/open
function rlk:boss/scarlet/rig/m/forearm_r/brim
function rlk:boss/scarlet/rig/m/face/calm
scoreboard players set @s hrRigHat 0
scoreboard players set @s hrRigSw 1
scoreboard players set @s hrRigSc 1
scoreboard players set @s hrRigCu 0
scoreboard players set @s hrRigBo 0
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"cs0"}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] 881.968 202.12 19.892 facing 882.787 201.959 15.98
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:1}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sqh"]}
tp @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] 881.968 202.12 19.892 facing 882.787 201.959 15.98
execute at @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1] run function rlk:mboss/cam/spawn_at {id:2}
kill @e[type=minecraft:marker,tag=rlk_hr_sqh,limit=1]
tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] 882.7873 201.9592 15.9796 -168.177 2.299
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/float
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:3}
scoreboard players set #mbCamId mb 1
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:cs0
function rlk:view/moon/set {x:890.516d,y:210.001d,z:-18.317d,s:1.3333}
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:6,out:8}
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
