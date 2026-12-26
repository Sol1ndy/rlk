# 패턴 3 연속 찌르기: 42틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b42","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.6895f,1.7131f,2.2568f],left_rotation:[-0.195f,-0.5414f,-0.262f,0.7747f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/dart"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b42","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.6895f,1.7131f,2.2568f],left_rotation:[0.7066f,0.167f,0.5778f,-0.3728f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/dart"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b42] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
scoreboard players set #btRun tmp 0
execute at @s rotated as @s rotated ~ 0 positioned ^-0.3 ^1.22 ^2.68 run function rlk:boss/raiden/fx/snd/zap_big
execute at @s rotated as @s rotated ~ 0 positioned ^-0.3 ^0.95 ^2.68 run function rlk:boss/raiden/fx/p/arc {r:7}
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/wind
