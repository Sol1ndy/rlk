# 패턴 3 길어지는 찌르기: 63틱
execute at @s rotated as @s rotated ~ 0 positioned ^-1.01 ^1.06 ^2.29 run function rlk:boss/raiden/fx/snd/thrust
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t64] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t64] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t63] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t65","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:117b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.2596f,0.884f,2.9959f],left_rotation:[-0.2934f,-0.295f,-0.3348f,0.8455f],scale:[0.185f,0.1188f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:70}}}
function rlk:boss/raiden/fx/e/tr
