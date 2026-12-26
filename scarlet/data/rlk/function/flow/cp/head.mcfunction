# (매크로 d 도; @s = 표식, at @s) 머리와 거기 붙은 셋을 몸이 보는 쪽에서 d 만큼 돌린 쪽으로(flow/cp/gaze)
$rotate @e[type=minecraft:item_display,tag=rlk_hr_head,limit=1] ~$(d) 0
$rotate @e[type=minecraft:item_display,tag=rlk_hr_face,limit=1] ~$(d) 0
$rotate @e[type=minecraft:item_display,tag=rlk_hr_hat,limit=1] ~$(d) 0
$rotate @e[type=minecraft:item_display,tag=rlk_hr_hat_strings,limit=1] ~$(d) 0
