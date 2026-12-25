# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 1번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 5
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[3.001f,-0.778f,0f],scale:[1.373f,1.373f,1.373f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.07724f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-3.395f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.55362f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-0.192,h:-0.008,s:2.191}
scoreboard players set #wdT tmp -3135
scoreboard players set #wdE tmp 94
function rlk:settings/room/slide_own
