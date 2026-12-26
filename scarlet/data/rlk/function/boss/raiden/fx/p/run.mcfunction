# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 바닥을 달리는 번개의 한 마디(길이 1.1칸, 높이 1.2칸). 매 틱 머리의 자리(바닥)에서, 가는 쪽을 보고 부른다. 두 틱은 높이 서고, 두 틱은 낮아지고, 세 틱은 바닥에 가늘게 남는다. 플레이어를 지난 마디는 카메라의 코앞이라 높이와 굵기가 반이다. 7틱
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_rd_fn","rlk_room","rlk_mb_aux","rlk_rd_fl"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/run"}},data:{w:2,n:{item:{count:2},data:{w:2,n:{item:{count:3},data:{w:3,n:{data:{w:0}}}}}}}}
execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_fn,distance=..0.1] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
