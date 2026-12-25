# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 3번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 0
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[1.788f,-0.463f,0f],scale:[1.707f,1.707f,1.707f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.7624f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-4.672f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.30159f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-1.405,h:-0.323,s:1.857}
scoreboard players set #wdT tmp -6376
scoreboard players set #wdE tmp 56
function rlk:settings/room/slide_own
