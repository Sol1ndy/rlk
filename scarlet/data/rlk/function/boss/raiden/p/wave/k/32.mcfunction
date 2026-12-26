# 패턴 8 바닥을 달리는 번개: 32틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t33] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t33] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t32] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t34","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:19b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-1.5702f,2.7275f,0.2987f],left_rotation:[-0.3194f,0.1227f,-0.4176f,0.8418f],scale:[0.3494f,0.1207f,1f],right_rotation:[0f,0f,0.6449f,0.7643f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:39}}}
function rlk:boss/raiden/fx/e/tr
