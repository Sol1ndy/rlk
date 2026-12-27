# 패턴 52 사라지는 박자 2: 52틱
scoreboard players set #rdfS tmp 0
execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set #rdfS tmp 1
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_new","rlk_rd_t54","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:16b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.6113f,5.6202f,-0.4495f],left_rotation:[0.5154f,-0.4468f,0.4957f,0.5376f],scale:[0.1536f,0.1437f,1f],right_rotation:[0f,0f,0f,1f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p3",color:"white"}]},start_interpolation:0,interpolation_duration:4,text_opacity:26b,PortalCooldown:58}}}
function rlk:boss/raiden/fx/e/p3/trail
