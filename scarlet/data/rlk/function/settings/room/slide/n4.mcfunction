# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 4번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 2
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[1.086f,-0.211f,0f],scale:[1.976f,1.976f,1.976f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.80332f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:0,transformation:{translation:[4.336f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.15568f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-2.107,h:-0.575,s:1.588}
scoreboard players set #wdT tmp -6215
scoreboard players set #wdE tmp 34
function rlk:settings/room/slide_own
