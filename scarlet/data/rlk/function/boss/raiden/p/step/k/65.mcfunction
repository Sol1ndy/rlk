# 패턴 1 큰 걸음 베기: 65틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t66] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t66] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t65] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t67","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:28b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-2.3845f,0.4241f,1.6322f],left_rotation:[0.1761f,0.5138f,0.8113f,-0.2163f],scale:[0.4575f,0.1684f,1f],right_rotation:[0f,0f,-0.7064f,0.7078f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:72}}}
function rlk:boss/raiden/fx/e/tr
