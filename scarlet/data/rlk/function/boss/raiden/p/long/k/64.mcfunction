# 패턴 3 길어지는 찌르기: 64틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.11 ^0 ^0.75 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t65] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t65] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t64] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t66","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:111b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.012f,0.6764f,3.3252f],left_rotation:[-0.0081f,-0.4193f,-0.8784f,0.2292f],scale:[0.1188f,0.1047f,1f],right_rotation:[0f,0f,0.7071f,0.7071f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:71}}}
function rlk:boss/raiden/fx/e/tr
