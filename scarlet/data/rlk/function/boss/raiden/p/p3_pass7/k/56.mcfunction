# 패턴 32 다섯 손으로 일곱 번: 56틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t56] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #rdfS tmp 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set #rdfS tmp 1
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_new","rlk_rd_t58","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:20b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.4289f,6.2441f,1.3443f],left_rotation:[-0.1684f,-0.2488f,0.6102f,0.7331f],scale:[0.3593f,0.0592f,1f],right_rotation:[0f,0f,-0.7042f,0.71f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p3",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:62}}}
function rlk:boss/raiden/fx/e/p3/trail
execute at @s rotated as @s rotated ~ 0 positioned ^0.49 ^2.08 ^0.52 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.49 ^2.08 ^0.52 run function rlk:boss/raiden/fx/snd/p3/pass
