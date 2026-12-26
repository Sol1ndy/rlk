# 패턴 1 빠르게 세 번 베기: 29틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t30] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t30] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t29] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t31","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:15b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.8792f,0.201f,2.9035f],left_rotation:[-0.3439f,0.502f,0.6422f,0.4661f],scale:[0.3881f,0.1132f,1f],right_rotation:[0f,0f,0.7014f,0.7128f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:36}}}
function rlk:boss/raiden/fx/e/tr
