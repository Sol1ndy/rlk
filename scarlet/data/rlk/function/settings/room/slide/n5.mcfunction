# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 5번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 5
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.543f,-0.06f,0f],scale:[2.136f,2.136f,2.136f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.65564f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[3.764f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.04294f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-2.65,h:-0.725,s:1.428}
scoreboard players set #wdT tmp -5063
scoreboard players set #wdE tmp 17
function rlk:settings/room/slide_own
