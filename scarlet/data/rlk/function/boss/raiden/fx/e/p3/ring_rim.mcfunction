# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
execute if score #rdfA tmp matches 3..8 run return run function rlk:boss/raiden/fx/e/p3/ring_rim_near
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_rd_fn","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0.09f],left_rotation:[0f,0f,0f,1f],scale:[0.9984f,0.9984f,0.9984f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/rim"}},data:{w:3,n:{item:{count:2},start_interpolation:0,interpolation_duration:2,transformation:{scale:[1.248f,1.248f,1.248f]},data:{w:2,n:{item:{count:1},data:{w:3,n:{item:{count:2},data:{w:2,n:{data:{w:0}}}}}}}}}}
tp @e[type=minecraft:item_display,tag=rlk_rd_fn,distance=..0.1] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
