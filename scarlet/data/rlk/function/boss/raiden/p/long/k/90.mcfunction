# 패턴 3 길어지는 찌르기: 90틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t91] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t91] rdm 7
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t92","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:59b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.41f,1.1884f,2.4226f],left_rotation:[-0.2583f,-0.2746f,-0.3687f,0.8497f],scale:[0.1391f,0.1187f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:97}}}
function rlk:boss/raiden/fx/e/tr
