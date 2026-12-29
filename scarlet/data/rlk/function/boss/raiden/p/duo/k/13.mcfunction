# 패턴 2 두 번, 쉼, 두 번: 13틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t14] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t14] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t13] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t15","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:110b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.2966f,0.8424f,2.8658f],left_rotation:[0.5055f,0.448f,0.556f,-0.4843f],scale:[0.3773f,0.248f,1f],right_rotation:[0f,0f,-0.6978f,0.7163f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:19}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t15","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:117b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.9392f,0.7806f,2.7363f],left_rotation:[0.5539f,0.3844f,0.4781f,-0.5628f],scale:[0.3799f,0.2687f,1f],right_rotation:[0f,0f,-0.6908f,0.723f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:19}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t15","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:124b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.494f,0.748f,2.4474f],left_rotation:[-0.2839f,0.6144f,0.6308f,0.3794f],scale:[0.389f,0.2237f,1f],right_rotation:[0f,0f,0.6879f,0.7258f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:19}}}
function rlk:boss/raiden/fx/e/tr
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:36,a:75,tell:1,dmg:34}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/duo
function rlk:boss/raiden/rig/volt/high
