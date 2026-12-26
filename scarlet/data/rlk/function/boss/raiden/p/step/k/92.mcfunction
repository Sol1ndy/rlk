# 패턴 1 큰 걸음 베기: 92틱
scoreboard players set #btOn tmp 1
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/wind
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t93] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t93] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t92] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t94","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:26b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.9803f,0.3054f,2.8715f],left_rotation:[-0.2569f,0.6368f,0.4671f,0.557f],scale:[0.412f,0.1557f,1f],right_rotation:[0f,0f,0.6969f,0.7171f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:99}}}
function rlk:boss/raiden/fx/e/tr
