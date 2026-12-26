# 패턴 2 되돌려 베기: 80틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t81] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t81] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t80] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t82","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:55b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[2.5591f,0.6696f,-0.4691f],left_rotation:[-0.2317f,-0.4671f,-0.8505f,0.0682f],scale:[0.4181f,0.1172f,1f],right_rotation:[0f,0f,0.7021f,0.7121f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:87}}}
function rlk:boss/raiden/fx/e/tr
execute at @s rotated as @s rotated ~ 0 positioned ^3.29 ^0 ^1.08 positioned ~ 201 ~ rotated ~-163 ~ run function rlk:boss/raiden/fx/p/scrape
