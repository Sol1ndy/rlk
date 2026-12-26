# 하나씩 나선다 (실행자 없음; flow/tr/turn, #flOne fl 1 인 공터에서 1초마다): 몸에서 가장 가까운 하나에 표식 rlk_fl_1. 나머지는 몇 칸 떨어져 지켜본다(flow/tr/back). 홍련이 말하는 동안(#lsH)에는 아무도 나서지 않는다
tag @e[tag=rlk_fl_1] remove rlk_fl_1
execute unless score #lsH fl matches 1 at @e[tag=rlk_body,limit=1] run tag @e[tag=rlk_fl_ch,sort=nearest,limit=1] add rlk_fl_1
