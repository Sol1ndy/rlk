# 패턴 2 되돌려 베기: 52틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t53] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t53] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t52] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t54","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:81b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-2.4757f,1.7084f,-0.5265f],left_rotation:[-0.6025f,-0.0596f,-0.2356f,0.7603f],scale:[0.3616f,0.1616f,1f],right_rotation:[0f,0f,0.6971f,0.717f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:59}}}
function rlk:boss/raiden/fx/e/tr
