# 패턴 14 북 4: 109틱
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t110] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t110] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t110] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t110] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t110] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t110] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t109] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t111","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:67b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.684f,0.7047f,3.8126f],left_rotation:[0.1499f,0.2176f,0.6204f,-0.7384f],scale:[0.3281f,0.3054f,1f],right_rotation:[0f,0f,-0.7071f,0.7071f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:114}}}
execute if score #rdfS tmp matches 1 run summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t111","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:67b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.684f,0.7047f,3.8126f],left_rotation:[-0.178f,0.1166f,0.749f,0.6275f],scale:[0.3281f,0.3054f,1f],right_rotation:[0f,0f,0.7071f,0.7071f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:114}}}
function rlk:boss/raiden/fx/e/tr
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:60,a:55,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/drum4
