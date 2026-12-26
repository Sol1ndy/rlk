# 패턴 4 파고들어 세 번, 옆에서 한 번: 15틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t16] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t15] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b15","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0.5342f,1.9834f,3.1113f],left_rotation:[0.8207f,0.3828f,0.0305f,0.4232f],scale:[1.0369f,1.0369f,1.0369f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b15","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0.5368f,1.9554f,3.0512f],left_rotation:[0.9231f,0.3505f,-0.157f,-0.0226f],scale:[1.0369f,1.0369f,1.0369f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b15] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
