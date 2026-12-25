# (매크로 y p = 라디안; settings/room/turn) 가운데 스킨의 표시에. 바뀐 틱에만 부른다: 같은 값에 보간 시작만 다시 보내면 마지막 움직임을 되풀이한다
$data merge entity @e[type=minecraft:item_display,tag=rlk_wd_c,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:$(p)f,axis:[1f,0f,0f]},right_rotation:{angle:$(y)f,axis:[0f,1f,0f]}}}
