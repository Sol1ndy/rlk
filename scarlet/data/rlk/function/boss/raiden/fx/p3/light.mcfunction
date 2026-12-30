# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 시계를 도는 보라색 빛: 매듭처럼 뭉친 번개 한 조각과 짧은 꼬리. 부른 자리에서, 가는 쪽을 보고 부른다. 태그 rlk_rd_lt. 옮기는 일은 모듈이 tp 로 하고, 갈 쪽으로 돌려 준다(꼬리가 뒤에 있다). 스스로 튄다. kill 이나 ring_shut 이 거둔다
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_rd_fn","rlk_room","rlk_mb_aux","rlk_rd_lt"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.2f,1.2f,1.2f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/knot"}},data:{w:9999,n:{data:{w:0}}}}
tp @e[type=minecraft:item_display,tag=rlk_rd_fn,distance=..0.1] ~ ~ ~ ~ ~
schedule function rlk:boss/raiden/fx/e/world 1t replace
