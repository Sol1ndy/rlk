# 패턴 3 길어지는 찌르기: 93틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.31 ^0 ^0.73 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.6 ^0 ^-0.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:60,w:20,tell:1,dmg:105}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/long
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t94] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t94] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t93] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t95","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:63b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.6008f,0.3984f,3.8099f],left_rotation:[-0.5003f,-0.0519f,0.5114f,0.6968f],scale:[0.1187f,0.0761f,1f],right_rotation:[0f,0f,-0.7071f,0.7071f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:100}}}
function rlk:boss/raiden/fx/e/tr
