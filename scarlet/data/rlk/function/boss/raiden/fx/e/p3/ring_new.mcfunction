# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
$summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_f3","rlk_rd_fh","rlk_rd_rg","rlk_rd_rg_a","rlk_rd_rg$(i)","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.0544f,0.0544f,1f],right_rotation:{axis:[0f,0f,1f],angle:$(a)f}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/well"}}}
$summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_f3","rlk_rd_fh","rlk_rd_rg","rlk_rd_rg_b","rlk_rd_rg$(i)","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0.05f],left_rotation:[0f,0f,0f,1f],scale:[0.0544f,0.0544f,1f],right_rotation:{axis:[0f,0f,1f],angle:$(a)f}},item:{id:"minecraft:paper",count:3,components:{"minecraft:item_model":"rlk:mboss_rd/well"}}}
tp @e[type=minecraft:item_display,tag=rlk_rd_fh,distance=..0.1] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=rlk_rd_fh,distance=..0.1] rdm 12
tag @e[type=minecraft:item_display,tag=rlk_rd_fh,distance=..0.1] remove rlk_rd_fh
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
