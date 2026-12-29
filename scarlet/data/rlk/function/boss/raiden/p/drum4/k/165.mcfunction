# 패턴 14 북 4: 165틱
scoreboard players set #rdfS tmp 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set #rdfS tmp 1
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t167","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:20b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-3.0829f,6.9291f,-0.1494f],left_rotation:[0.6127f,-0.3182f,0.6399f,0.3375f],scale:[0.2123f,0.0656f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:171}}}
function rlk:boss/raiden/fx/e/tr
