# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_rd_wv","rlk_rd_f3","rlk_room","rlk_mb_aux","rlk_rd_fh"],billboard:"fixed",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:op/fx/wave"}},item_display:"none",brightness:{sky:15,block:15},view_range:8f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0.336f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.44f,0.96f,1.44f],right_rotation:[0f,0f,0f,1f]},data:{w:1,n:{teleport_duration:1,start_interpolation:0,interpolation_duration:4,PortalCooldown:30000,transformation:{translation:[0f,1.12f,0f],left_rotation:[0f,0f,0f,1f],scale:[4.8f,4.8f,4.8f]},data:{w:90,n:{data:{w:0}}}}}}
tp @e[tag=rlk_rd_fh,distance=..0.1] ~ ~ ~ ~ ~
tag @e[tag=rlk_rd_fh,distance=..0.1] remove rlk_rd_fh
