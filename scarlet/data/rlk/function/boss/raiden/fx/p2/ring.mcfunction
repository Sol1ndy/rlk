# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 퍼지는 번개 고리: 한 번 부르면 패턴의 틱마다 0.8칸씩 17칸까지 스스로 넓어진다(난이도의 빠르기를 따른다). 고리의 가운데의 바닥(몸 앞 1.2칸)에서, 몸이 보는 쪽을 보고 부른다
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fr","rlk_rd_fv","rlk_room","rlk_mb_aux","rlk_rd_frn"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.5f,1.25f,0.5f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/ring"}}}
execute rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_rd_frn,distance=..0.1] run function rlk:boss/raiden/fx/e/p2/ring_new
schedule function rlk:boss/raiden/fx/e/world 1t replace
schedule function rlk:boss/raiden/fx/e/p2/ring 1t replace
