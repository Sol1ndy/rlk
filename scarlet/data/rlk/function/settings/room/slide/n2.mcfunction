# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 2번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 2
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[2.49f,-0.688f,0f],scale:[1.468f,1.468f,1.468f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.4382f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-3.932f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.4475f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-0.702,h:-0.097,s:2.096}
scoreboard players set #wdT tmp -4915
scoreboard players set #wdE tmp 78
function rlk:settings/room/slide_own
