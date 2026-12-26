# 패턴 5 지나가며 베기 세 번: 16틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t17] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t17] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t16] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b16","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-1.3523f,0.8361f,1.2737f],left_rotation:[0.8503f,-0.1503f,0.4091f,0.2952f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b16","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-1.377f,0.9092f,1.2945f],left_rotation:[0.618f,-0.3222f,0.2935f,0.6543f],scale:[1.3f,1.3f,1.3f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b16] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
execute at @s rotated as @s rotated ~ 0 positioned ^0.59 ^0.83 ^1.64 run function rlk:boss/raiden/fx/snd/zap_big
execute at @s rotated as @s rotated ~ 0 positioned ^0.59 ^0.83 ^1.64 run function rlk:boss/raiden/fx/p/arc {r:7}
execute at @e[type=minecraft:marker,tag=rlk_rd_p_pass,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_rd_p_pass,limit=1] run function rlk:boss/raiden/fx/p/streak with storage rlk:rdm dash
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.6 at @e[tag=rlk_body,limit=1,distance=..1.2] positioned ~ ~1.15 ~ rotated as @s rotated ~ 0 run function rlk:boss/raiden/fx/p/slash {a:-1}
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.6 unless entity @e[tag=rlk_body,limit=1,distance=..1.2] positioned ~ ~1.15 ~ run function rlk:boss/raiden/fx/p/slash {a:-1}
