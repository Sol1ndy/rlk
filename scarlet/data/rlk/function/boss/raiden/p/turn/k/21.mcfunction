# 패턴 10 흘려내고 옆에서: 21틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t22] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t22] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t21] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b21","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[1.1255f,0.8435f,3.0407f],left_rotation:[0.4092f,0.0672f,-0.1203f,0.902f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b21","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[1.1174f,0.7681f,3.061f],left_rotation:[0.7734f,0.0054f,-0.1377f,0.6188f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b21] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
