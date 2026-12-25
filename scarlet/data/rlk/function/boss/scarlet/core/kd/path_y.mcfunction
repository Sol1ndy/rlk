# 공중에서 맞았다: 다음 틱의 높이(#t4 = 바닥에서, 칸 x 1000; @s = 몸, core/kd/path) = 처음 높이 x (1 - (k / 10)^2). 서 있었으면 0.
scoreboard players operation #t4 hr = #kdy0 hr
scoreboard players remove #t4 hr 201000
scoreboard players operation #t5 hr = #kdm hr
scoreboard players operation #t5 hr *= #kdm hr
scoreboard players set #t hr 100
scoreboard players operation #t hr -= #t5 hr
scoreboard players operation #t4 hr *= #t hr
scoreboard players operation #t4 hr /= #c100 hr
