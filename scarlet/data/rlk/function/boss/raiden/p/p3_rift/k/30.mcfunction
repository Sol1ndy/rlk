# 패턴 35 소용돌이의 손: 30틱
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h2,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h2,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h2,limit=1] rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t31] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t31] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t30] run data modify entity @s {} merge from entity @s data.a
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b30","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[3.6552f,-1.2596f,3.2177f],left_rotation:[0.4785f,0.1611f,0.8267f,0.2485f],scale:[1.0254f,1.0254f,1.0254f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b30","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[2.4867f,0.0693f,4.3884f],left_rotation:[0.3074f,0.3409f,0.8494f,0.2604f],scale:[0.9411f,0.9411f,0.9411f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h2,limit=1] rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b30] ~ ~ ~ ~ ~
function rlk:boss/raiden/fx/e/p3/trail
function rlk:boss/raiden/rig3/volt/v_h/off
