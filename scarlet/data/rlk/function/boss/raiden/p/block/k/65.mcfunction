# 패턴 8 막고 한 번씩: 65틱
execute if score #bh rdm matches 2.. run scoreboard players set #hzEl mb 0
execute if score #bh rdm matches 2.. run scoreboard players set #hzKB mb 0
execute if score #bh rdm matches 2.. run scoreboard players set #hzNoParry mb 0
execute if score #bh rdm matches 2.. at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:36,a:75,tell:1,dmg:99}
execute if score #bh rdm matches 2.. as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/block
execute unless score #bh rdm matches 2.. run scoreboard players set #hzEl mb 0
execute unless score #bh rdm matches 2.. run scoreboard players set #hzKB mb 0
execute unless score #bh rdm matches 2.. run scoreboard players set #hzNoParry mb 0
execute unless score #bh rdm matches 2.. at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:36,a:75,tell:1,dmg:81}
execute unless score #bh rdm matches 2.. as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/block
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t66] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t66] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t65] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t67","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:110b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.9996f,0.6414f,2.5558f],left_rotation:[0.3174f,0.622f,0.5656f,-0.4387f],scale:[0.4115f,0.1938f,1f],right_rotation:[0f,0f,-0.7052f,0.709f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:72}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t67","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:117b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-1.3833f,0.6076f,2.3177f],left_rotation:[0.282f,0.6104f,0.6425f,-0.3676f],scale:[0.4347f,0.1653f,1f],right_rotation:[0f,0f,-0.698f,0.7161f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:72}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t67","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:124b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-1.6898f,0.6521f,2.058f],left_rotation:[0.2696f,0.5605f,0.7261f,-0.293f],scale:[0.4606f,0.1566f,1f],right_rotation:[0f,0f,-0.7021f,0.7121f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:72}}}
function rlk:boss/raiden/fx/e/tr
