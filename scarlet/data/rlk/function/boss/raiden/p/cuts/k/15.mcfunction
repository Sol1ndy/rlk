# 패턴 16 빠르게 네 번 베기: 15틱
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~-0.4 ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t16] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t15] run data modify entity @s {} merge from entity @s data.a
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t17","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:106b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[-0.5279f,1.4675f,4.9232f],left_rotation:[0.481f,0.4741f,0.5516f,-0.4895f],scale:[0.6247f,0.3879f,1f],right_rotation:[0f,0f,-0.6923f,0.7216f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:20}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t17","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:114b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[0.4756f,1.4369f,4.8924f],left_rotation:[-0.4317f,0.5213f,0.5778f,0.4562f],scale:[0.5833f,0.3749f,1f],right_rotation:[0f,0f,0.6977f,0.7164f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:20}}}
summon minecraft:text_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_new","rlk_rd_t17","rlk_room","rlk_mb_aux"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,text_opacity:123b,brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{translation:[1.3758f,1.4859f,4.7128f],left_rotation:[-0.3815f,0.5568f,0.6395f,0.3682f],scale:[0.5625f,0.3208f,1f],right_rotation:[0f,0f,0.683f,0.7305f]},data:{a:{text:{text:"",extra:[{text:"",font:"rlk:mboss_rd_p2",color:"white"}]},start_interpolation:0,interpolation_duration:3,text_opacity:26b,PortalCooldown:20}}}
function rlk:boss/raiden/fx/e/tr
execute if score #rdfS tmp matches 0 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b15","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-6.5623f,4.137f,3.1024f],left_rotation:[0.4857f,-0.5669f,-0.0626f,0.6623f],scale:[1.1307f,1.1307f,1.1307f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute if score #rdfS tmp matches 1 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_tr","rlk_rd_fv","rlk_rd_b15","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-6.5481f,4.1454f,3.103f],left_rotation:[0.4102f,-0.5567f,-0.1244f,0.7116f],scale:[1.1307f,1.1307f,1.1307f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute unless score #dk rdm matches 1..4 rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b15] ~ ~ ~ ~ ~
execute if score #dk rdm matches 1 rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b15] ~ ~-0.1 ~ ~ ~
execute if score #dk rdm matches 2 rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b15] ~ ~-0.2 ~ ~ ~
execute if score #dk rdm matches 3 rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b15] ~ ~-0.3 ~ ~ ~
execute if score #dk rdm matches 4 rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b15] ~ ~-0.4 ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:66,a:70,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/cuts
function rlk:boss/raiden/rig2/volt/v_g/low
