# 패턴 35 소용돌이의 손: 19틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] run function rlk:mboss/hz/disc {r:22,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_rift
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h1,limit=1] rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t20] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t20] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t19] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_new","rlk_rd_t21","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:107b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-1.0833f,-1.4013f,4.2496f],left_rotation:[0.3812f,0.4997f,0.6712f,-0.3931f],scale:[0.4815f,0.2526f,1f],right_rotation:[0f,0f,-0.6923f,0.7216f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p3",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:24}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_new","rlk_rd_t21","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:109b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.4848f,-1.5245f,4.4414f],left_rotation:[0.4272f,0.4698f,0.6283f,-0.4494f],scale:[0.4319f,0.2334f,1f],right_rotation:[0f,0f,-0.6851f,0.7284f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p3",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:24}}}
function rlk:boss/raiden/fx/e/p3/trail
