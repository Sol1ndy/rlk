# 패턴 5 쓰러지는 창: 65틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 0
scoreboard players set #hzStr mb 1
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:42,w:20,tell:1,dmg:142}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/fall
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t66] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t66] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t65] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t67","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:70b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.0634f,0.211f,2.2436f],left_rotation:[0.6471f,-0.0197f,0.762f,-0.0161f],scale:[0.3807f,0.0656f,1f],right_rotation:[0f,0f,-0.7049f,0.7093f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:72}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t67","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:70b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.1621f,0.1799f,2.8438f],left_rotation:[-0.0271f,-0.0879f,0.7034f,0.7049f],scale:[0.0656f,0.0469f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:72}}}
function rlk:boss/raiden/fx/e/tr
