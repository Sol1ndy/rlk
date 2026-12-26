# 패턴 8 바닥을 달리는 번개: 28틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^0 ^0.5 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s rotated as @s rotated ~ 0 positioned ^2.89 ^-0.01 ^0.32 run function rlk:boss/raiden/fx/snd/swing
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t29] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t29] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t28] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t30","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:112b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.4015f,0.1147f,2.1374f],left_rotation:[-0.0635f,0.5661f,0.794f,0.2124f],scale:[0.3771f,0.312f,1f],right_rotation:[0f,0f,0.5367f,0.8438f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:35}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t30","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:122b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.6287f,0.1427f,2.4984f],left_rotation:[-0.1475f,0.5707f,0.7144f,0.377f],scale:[0.3925f,0.33f,1f],right_rotation:[0f,0f,0.5535f,0.8329f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:35}}}
function rlk:boss/raiden/fx/e/tr
function rlk:boss/raiden/rig/volt/high
