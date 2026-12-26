# 패턴 8 막고 한 번씩: 40틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t41] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t41] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t40] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t42","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:36b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[2.9826f,0.6801f,0.1484f],left_rotation:[-0.626f,0.005f,-0.0709f,0.7766f],scale:[0.4377f,0.1064f,1f],right_rotation:[0f,0f,-0.7024f,0.7118f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:47}}}
function rlk:boss/raiden/fx/e/tr
