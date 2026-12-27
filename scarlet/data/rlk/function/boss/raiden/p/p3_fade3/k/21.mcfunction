# 패턴 53 사라지는 박자 3: 21틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t22] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t22] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t21] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_new","rlk_rd_t23","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:51b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-3.1368f,2.0671f,0.7167f],left_rotation:[0.031f,0.2042f,0.9743f,0.0899f],scale:[0.4516f,0.2651f,1f],right_rotation:[0f,0f,-0.698f,0.7161f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p3",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:26}}}
function rlk:boss/raiden/fx/e/p3/trail
