# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 가는 번개 한두 가닥이 둘레를 스쳐 튄다(가운데는 비어 있다). {r} = 반지름(10분의 1칸). 튀는 자리(날의 끝, 손잡이 …)에서 부른다. 방향은 쓰지 않는다. 4틱
$summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_room","rlk_mb_aux"],billboard:"center",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[$(r)e-1f,$(r)e-1f,$(r)e-1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/arc"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{data:{w:0}}}}}}
schedule function rlk:boss/raiden/fx/e/world 1t replace
