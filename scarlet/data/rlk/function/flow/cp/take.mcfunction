# 장면이 남긴 홍련(표식 rlk_st_hr, 리그째)을 이어받는다 (실행자 없음; flow/op/done_b · done_d): 선 자리에서 그대로
function rlk:flow/cp/off
execute as @e[type=minecraft:marker,tag=rlk_st_hr,limit=1] at @s run function rlk:flow/cp/own
