# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_rd_fn","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:0f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,2.5f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/home"}},data:{w:2,n:{view_range:2f,item:{count:1},data:{w:1,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{data:{w:0}}}}}}}}}}
tp @e[type=minecraft:item_display,tag=rlk_rd_fn,distance=..0.1] ~ ~ ~ ~ ~
