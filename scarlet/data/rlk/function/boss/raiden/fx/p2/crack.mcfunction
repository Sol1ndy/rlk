# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 북이 터진 자리의 번개: 테에서 밖으로 크게 갈라진다. 카메라 쪽으로 당겨 놓은 표식에서 부른다. 방향은 쓰지 않는다. 6틱
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_room","rlk_mb_aux"],billboard:"center",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.92f,1.92f,1.92f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/pop"}},data:{w:1,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:2,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
schedule function rlk:boss/raiden/fx/e/world 1t replace
