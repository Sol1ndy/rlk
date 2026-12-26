# 패턴 15 북 5: 111틱
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t112] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t112] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t112] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t112] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t112] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t112] rdm 6
execute if score #rdfS tmp matches 0 run summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t113","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:99b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.4939f,1.7791f,2.9591f],left_rotation:[0.1166f,0.4089f,0.8134f,-0.397f],scale:[0.4713f,0.3281f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:117}}}
execute if score #rdfS tmp matches 1 run summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t113","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:99b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.4939f,1.7791f,2.9591f],left_rotation:[0.2214f,0.1693f,0.8945f,-0.3496f],scale:[0.4713f,0.3281f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:117}}}
function rlk:boss/raiden/fx/e/tr
function rlk:boss/raiden/rig2/volt/v_l/high
