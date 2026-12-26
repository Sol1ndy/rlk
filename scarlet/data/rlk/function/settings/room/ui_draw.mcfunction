# 흰 방에 놓이는 것 (@s = 플레이어; settings/room/enter, 밖에서 지워졌으면 settings/room/p2). 벽 · 바닥 · 이름 · 화살표 · × 는 모두 안감 한 장의 그림이다(리소스팩의
# 셰이더 studio.glsl, tools/build_skin_room.py; 상태는 settings/room/say). 스킨 셋은 디스플레이 하나씩: 모두 120.5 196.9421 7.5 에 있고 자리 · 크기 · 돌아간 각도는
# transformation 으로만 정한다(옷걸이를 밀듯 넘길 때 틱 사이가 이어진다). brightness 의 두 수가 셰이더에게 무엇인지 알린다: 11 5 스킨, 12 5 안감
execute if score #wdM tmp matches 2 run return run function rlk:settings/room/sk/draw
kill @e[tag=rlk_wd]
kill @e[tag=rlk_ptr]
execute in minecraft:overworld run summon minecraft:item_display 120.5 195.5 5.5 {Tags:["rlk_wd","rlk_wd_bg"],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:skin/room"}},item_display:"none",brightness:{sky:12,block:5},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[12.98f,12.98f,8.98f],right_rotation:[0f,0f,0f,1f]}}
execute if score #wdN tmp matches 1 in minecraft:overworld run function rlk:settings/room/figs {c:"rapi",r:"2b",l:"eve"}
execute if score #wdN tmp matches 2 in minecraft:overworld run function rlk:settings/room/figs {c:"2b",r:"eve",l:"rapi"}
execute if score #wdN tmp matches 3 in minecraft:overworld run function rlk:settings/room/figs {c:"eve",r:"rapi",l:"2b"}
scoreboard players operation #wdNs tmp = #wdN tmp
scoreboard players set #wdNm tmp 7
scoreboard players set #wdSl tmp 0
scoreboard players set #wdQ tmp 0
scoreboard players set #wdG tmp 0
scoreboard players set #wdYaw tmp 0
scoreboard players set #wdPch tmp 0
scoreboard players set #wdYw tmp 0
scoreboard players set #wdPw tmp 0
scoreboard players set #wdVy tmp 0
scoreboard players set #wdVp tmp 0
scoreboard players set #wdSayW tmp -1
# 포인터(player/death/ui_draw 와 같은 것)
data remove storage rlk:ptr was
execute in minecraft:overworld run summon minecraft:text_display 120.5 196.62 9.7 {Tags:["rlk_dth","rlk_ptr"],Rotation:[180f,0f],see_through:1b,background:0,text_opacity:-126b,text:{text:"\ue111",font:"rlk:death",color:"#F9FFFF",shadow_color:0}}
# 누르고 있기를 읽을 수 없는 세계에서만: 눈을 감싼 인터랙션(이것이 있으면 방벽이 눌리지 않는다)
execute if score #wdFb tmp matches 1 in minecraft:overworld run summon minecraft:interaction 120.5 194.6 3.5 {Tags:["rlk_wd","rlk_wd_int"],width:3f,height:4f,response:0b}
