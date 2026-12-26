# 패턴 3 길어지는 찌르기: 48틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t49] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t49] rdm 7
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t50","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:89b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.9683f,1.042f,2.4055f],left_rotation:[-0.2714f,-0.3914f,-0.1457f,0.8671f],scale:[0.145f,0.1188f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:55}}}
function rlk:boss/raiden/fx/e/tr
