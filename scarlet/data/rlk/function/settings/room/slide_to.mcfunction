# (매크로 x h s y p; settings/room/slide_own)
$data merge entity @e[type=minecraft:item_display,tag=rlk_wd_c,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[$(x)f,$(h)f,0f],scale:[$(s)f,$(s)f,$(s)f],left_rotation:{angle:$(p)f,axis:[1f,0f,0f]},right_rotation:{angle:$(y)f,axis:[0f,1f,0f]}}}
