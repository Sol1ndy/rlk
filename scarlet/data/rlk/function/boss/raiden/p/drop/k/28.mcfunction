# 패턴 6 머리 위에서 내려꽂기: 28틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.28 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.67 ^0 ^-0.23 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute as @e[type=minecraft:text_display,tag=rlk_rd_t28] run data modify entity @s {} merge from entity @s data.a
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b28","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.8581f,0.9172f,0.7476f],left_rotation:[0.7242f,-0.6824f,0.0379f,0.0922f],scale:[1.2567f,1.2567f,1.2567f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b28","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.8554f,0.9203f,0.7632f],left_rotation:[0.7119f,-0.6829f,-0.0281f,0.1617f],scale:[1.2567f,1.2567f,1.2567f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b28] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/sky
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/crack {r:30}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:13}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 run function rlk:boss/raiden/fx/snd/sky
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 run function rlk:boss/raiden/fx/snd/stuck
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 run function rlk:boss/raiden/fx/snd/thud
