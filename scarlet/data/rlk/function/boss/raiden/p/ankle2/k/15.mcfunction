# 패턴 62 발목 쓸기 (두 번): 15틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t16] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t15] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t17","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:110b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.8976f,0.3394f,2.9733f],left_rotation:[-0.4545f,0.4536f,0.5441f,0.54f],scale:[0.3043f,0.2597f,1f],right_rotation:[0f,0f,0.612f,0.7908f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:22}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t17","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:117b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-1.5886f,0.38f,2.6796f],left_rotation:[-0.5108f,0.3926f,0.4849f,0.5915f],scale:[0.2976f,0.2831f,1f],right_rotation:[0f,0f,0.6026f,0.798f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:22}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t17","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:124b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-2.155f,0.4344f,2.2665f],left_rotation:[0.2046f,0.6104f,0.7164f,-0.2689f],scale:[0.3044f,0.2268f,1f],right_rotation:[0f,0f,-0.6412f,0.7674f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:22}}}
function rlk:boss/raiden/fx/e/tr
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 1
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:39,a:100,tell:1,dmg:47}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/ankle2
execute at @s rotated as @s rotated ~ 0 positioned ^1.56 ^0.15 ^2.7 run function rlk:boss/raiden/fx/p/arc {r:5}
