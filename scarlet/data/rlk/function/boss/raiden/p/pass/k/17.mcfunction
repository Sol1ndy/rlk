# 패턴 5 지나가며 베기 세 번: 17틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t17] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b17","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[1.3471f,0.7987f,1.9213f],left_rotation:[0.9196f,0.0457f,-0.1304f,0.3678f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b17","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[1.3439f,0.7896f,1.9104f],left_rotation:[0.9473f,0.0345f,-0.1338f,0.2891f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b17] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
scoreboard players set #bs rdm 5
scoreboard players set #bkI rdm 1
scoreboard players set #bkP rdm 1
scoreboard players set #bkE rdm 0
scoreboard players set #bkL rdm 5
scoreboard players set #inv rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost/out/dash
function rlk:boss/raiden/core/blink/go
