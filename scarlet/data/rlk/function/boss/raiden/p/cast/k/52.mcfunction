# 패턴 7 번개 창 세 자루, 파고들기: 52틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t53] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t53] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t52] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t54","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:19b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.8772f,0.2894f,2.7077f],left_rotation:[-0.245f,0.5732f,0.5514f,0.5544f],scale:[0.3827f,0.1361f,1f],right_rotation:[0f,0f,0.6987f,0.7154f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:59}}}
function rlk:boss/raiden/fx/e/tr
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b52","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.707f,2.5132f,2.72f],left_rotation:[-0.0187f,-0.3255f,-0.4406f,0.8364f],scale:[1.0342f,1.0342f,1.0342f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b52","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.8078f,2.4807f,2.7497f],left_rotation:[0.6562f,-0.5478f,-0.0057f,0.5189f],scale:[1.0342f,1.0342f,1.0342f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b52] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
scoreboard players set #btRun tmp 0
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^0.74 ^2.41 run function rlk:boss/raiden/fx/snd/zap_big
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^0.74 ^2.41 run function rlk:boss/raiden/fx/p/arc {r:7}
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^0.74 ^2.41 run function rlk:boss/raiden/fx/p/cut {a:-57}
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/wind
