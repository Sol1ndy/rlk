# 패턴 35 소용돌이의 손: 40틱
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/snd/zap
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h3,limit=1] positioned ~ ~0.95 ~ run function rlk:boss/raiden/fx/p/arc {r:7}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_sw","rlk_rd_f3","rlk_rd_fv","rlk_rd_b40","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[-0.2799f,-2.328f,1.7791f],left_rotation:[-0.6637f,0.6757f,-0.2082f,-0.2439f],scale:[1.2f,1.2f,1.2f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/edge"}},data:{w:2,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h3,limit=1] rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_b40] ~ ~ ~ ~ ~
function rlk:boss/raiden/fx/e/p3/trail
scoreboard players set #btRun tmp 0
