# 패턴 3 길어지는 찌르기: 35틱
execute at @s rotated as @s rotated ~ 0 positioned ^-1.29 ^1.11 ^1.83 run function rlk:boss/raiden/fx/snd/thrust
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t36] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t36] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t35] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t37","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:117b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.6272f,0.9898f,2.6607f],left_rotation:[-0.3034f,-0.3437f,-0.2582f,0.8504f],scale:[0.1789f,0.1187f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:42}}}
function rlk:boss/raiden/fx/e/tr
