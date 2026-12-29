# 패턴 1 빠르게 세 번 베기: 20틱
execute at @s rotated as @s rotated ~ 0 positioned ^3 ^0 ^1.74 positioned ~ 201 ~ rotated ~79 ~ run function rlk:boss/raiden/fx/p/scrape
scoreboard players set #rdfS tmp 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set #rdfS tmp 1
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t22","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:49b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.6344f,0.3111f,1.8567f],left_rotation:[0.0057f,0.5951f,0.7746f,0.214f],scale:[0.4567f,0.3304f,1f],right_rotation:[0f,0f,0.4968f,0.8679f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:5,text_opacity:26b,PortalCooldown:27}}}
function rlk:boss/raiden/fx/e/tr
