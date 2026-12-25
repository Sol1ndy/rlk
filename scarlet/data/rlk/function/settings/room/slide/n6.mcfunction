# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 6번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 7
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.192f,-0.008f,0f],scale:[2.191f,2.191f,2.191f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.50729f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[3.395f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:0.03002f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-3.001,h:-0.778,s:1.373}
scoreboard players set #wdT tmp -4015
scoreboard players set #wdE tmp 6
function rlk:settings/room/slide_own
