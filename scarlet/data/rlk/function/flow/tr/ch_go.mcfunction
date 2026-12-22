# 추격 허스크가 다시 쫓음 (@s = 멈춰 있던 추격 허스크 rlk_fl_hold; flow/tr/ch): AI 를 켠다
tag @s remove rlk_fl_hold
data merge entity @s {NoAI:0b}
