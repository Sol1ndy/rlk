# 차례를 기다리는 적을 멈춘다 (@s = 다가오던 적, 앞에 서 있던 적; flow/tr/back): AI 를 끄고 표식 rlk_fl_back
tag @s remove rlk_fl_hold
tag @s add rlk_fl_back
data merge entity @s {NoAI:1b}
