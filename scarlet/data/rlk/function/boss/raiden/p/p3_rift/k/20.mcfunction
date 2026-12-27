# 패턴 35 소용돌이의 손: 20틱
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h1,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h1,limit=1] rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t21] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t21] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t20] run data modify entity @s {} merge from entity @s data.a
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b20","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-4.136f,-0.657f,2.7364f],left_rotation:[0.2503f,-0.4974f,-0.0024f,0.8306f],scale:[1.0122f,1.0122f,1.0122f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b20","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-2.6672f,-1.1677f,4.2581f],left_rotation:[0.3388f,-0.3001f,0.0014f,0.8917f],scale:[1.0018f,1.0018f,1.0018f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h1,limit=1] rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b20] ~ ~ ~ ~ ~
function rlk:boss/raiden/fx/e/p3/trail
function rlk:boss/raiden/rig3/volt/v_h/off
