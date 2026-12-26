# 패턴 6 머리 위에서 내려꽂기: 25틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t26] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t26] rdm 7
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t27","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:101b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.8564f,1.9223f,0.5851f],left_rotation:[-0.2029f,0.0276f,0.7065f,0.6774f],scale:[0.4523f,0.0053f,1f],right_rotation:[0f,0f,0.2716f,0.9624f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:32}}}
function rlk:boss/raiden/fx/e/tr
