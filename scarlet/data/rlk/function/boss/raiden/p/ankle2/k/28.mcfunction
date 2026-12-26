# 패턴 62 발목 쓸기 (두 번): 28틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t29] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t29] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t28] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t30","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:110b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.6745f,0.2489f,3.0331f],left_rotation:[0.4381f,0.4692f,0.5716f,-0.5111f],scale:[0.3017f,0.2901f,1f],right_rotation:[0f,0f,-0.5859f,0.8103f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:35}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t30","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:117b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.4543f,0.268f,2.7468f],left_rotation:[0.128f,0.6323f,0.7572f,-0.1028f],scale:[0.316f,0.2879f,1f],right_rotation:[0f,0f,0.0919f,0.9958f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:35}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t30","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:124b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[2.1212f,0.2948f,2.3137f],left_rotation:[-0.0774f,0.6428f,0.7461f,0.1554f],scale:[0.3034f,0.2533f,1f],right_rotation:[0f,0f,0.5224f,0.8527f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:35}}}
function rlk:boss/raiden/fx/e/tr
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 1
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:39,a:100,tell:1,dmg:47}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/ankle2
execute at @s rotated as @s rotated ~ 0 positioned ^-2.12 ^0.15 ^2.45 run function rlk:boss/raiden/fx/p/arc {r:5}
