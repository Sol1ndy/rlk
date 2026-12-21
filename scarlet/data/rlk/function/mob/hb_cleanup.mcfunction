# 체력바 정리 (주인 잃은 것 제거). 몹 또는 체력바가 존재할 때만 호출됨(메인 tick 게이팅)
execute as @e[tag=rlk_mob] on passengers run tag @s add rlk_hb_ok
kill @e[tag=rlk_hb_bg,tag=!rlk_hb_ok]
kill @e[tag=rlk_hb_fg,tag=!rlk_hb_ok]
tag @e[tag=rlk_hb_bg] remove rlk_hb_ok
tag @e[tag=rlk_hb_fg] remove rlk_hb_ok
kill @e[tag=rlk_hb_num,tag=!rlk_hb_ok]
tag @e[tag=rlk_hb_num] remove rlk_hb_ok
kill @e[tag=rlk_hb_bal,tag=!rlk_hb_ok]
tag @e[tag=rlk_hb_bal] remove rlk_hb_ok
