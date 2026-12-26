# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 막아 낸 번개가 북으로 돌아간다: 칼에서 북까지 이어진 굵은 가닥. 부딪친 자리에서 맨 위의 북을 보고(facing) 부른다. {l} = 북까지의 거리(10분의 1칸, 정수). 칼 쪽부터 꺼진다. 4틱
$summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_rd_fn","rlk_room","rlk_mb_aux"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,$(l)e-1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/home"}},data:{w:1,n:{item:{count:2},data:{w:1,n:{item:{count:3},data:{w:1,n:{item:{count:4},data:{w:1,n:{data:{w:0}}}}}}}}}}
tp @e[type=minecraft:item_display,tag=rlk_rd_fn,distance=..0.1] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
