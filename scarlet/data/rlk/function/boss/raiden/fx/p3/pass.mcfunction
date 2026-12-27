# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 칼이 손을 옮긴다: 자루에서 불티 셋과 가는 번개 한 가닥. 두 손이 만난 자리(자루)에서 부른다. 방향은 쓰지 않는다. 세 모양이 번갈아 나온다. 6틱
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/p3/pass_0
execute if score #rdfV tmp matches 1 run function rlk:boss/raiden/fx/e/p3/pass_1
execute if score #rdfV tmp matches 2 run function rlk:boss/raiden/fx/e/p3/pass_2
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_rd_fx","rlk_rd_fv","rlk_room","rlk_mb_aux"],billboard:"center",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.85f,0.85f,0.85f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss_rd/arc"}},data:{w:1,n:{item:{count:2},data:{w:2,n:{data:{w:0}}}}}}
function rlk:boss/raiden/fx/e/born
schedule function rlk:boss/raiden/fx/e/world 1t replace
