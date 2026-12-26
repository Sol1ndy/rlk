# 패턴 1 큰 걸음 베기: 36틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t37] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t37] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t36] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t38","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:36b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.9106f,0.3517f,2.2214f],left_rotation:[-0.2198f,0.625f,0.6617f,0.3511f],scale:[0.4115f,0.1852f,1f],right_rotation:[0f,0f,0.695f,0.719f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:43}}}
function rlk:boss/raiden/fx/e/tr
