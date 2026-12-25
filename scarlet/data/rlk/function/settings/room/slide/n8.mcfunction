# 다음 스킨으로: 모두 왼쪽으로 밀린다, 8틱 가운데 8번째 (생성: tools/build_skin_room.py; settings/room/slide)
scoreboard players set #wdNm tmp 7
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_r,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],scale:[2.2f,2.2f,2.2f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:-0.41888f,axis:[0f,1f,0f]}}}
data merge entity @e[type=minecraft:item_display,tag=rlk_wd_l,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[3.193f,-0.786f,0f],scale:[1.364f,1.364f,1.364f],left_rotation:{angle:0.10472f,axis:[1f,0f,0f]},right_rotation:{angle:0.06981f,axis:[0f,1f,0f]}}}
data modify storage rlk:skin v merge value {x:-3.193,h:-0.786,s:1.364}
scoreboard players set #wdT tmp -3400
scoreboard players set #wdE tmp 0
function rlk:settings/room/slide_own
# 자리표를 바꾸어 단다
tag @e[tag=rlk_wd_l] add rlk_wd_t
tag @e[tag=rlk_wd_l] remove rlk_wd_l
tag @e[tag=rlk_wd_c] add rlk_wd_l
tag @e[tag=rlk_wd_c] remove rlk_wd_c
tag @e[tag=rlk_wd_r] add rlk_wd_c
tag @e[tag=rlk_wd_r] remove rlk_wd_r
tag @e[tag=rlk_wd_t] add rlk_wd_r
tag @e[tag=rlk_wd_t] remove rlk_wd_t
