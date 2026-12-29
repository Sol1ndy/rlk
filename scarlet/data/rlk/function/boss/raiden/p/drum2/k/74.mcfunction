# 패턴 12 북 2: 74틱
scoreboard players set #rdfS tmp 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set #rdfS tmp 1
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t76","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:21b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-5.9265f,5.7951f,0.0631f],left_rotation:[-0.0265f,0.4445f,0.7792f,0.441f],scale:[0.5931f,0.2552f,1f],right_rotation:[0f,0f,-0.604f,0.797f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:80}}}
function rlk:boss/raiden/fx/e/tr
