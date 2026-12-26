# 한 걸음 (@s = 표식, at 옮길 자리에서 볼 쪽; flow/cp/walk · run · brisk · past): 0.3칸 앞이 비었고 바닥이 있으면 옮긴다. 흙길 위는 조금 낮다
execute if score #cpL fl matches 1.. run function rlk:flow/cp/carry
execute if block ^0.22 ^0.1 ^0.3 #rlk:dash_pass if block ^-0.22 ^0.1 ^0.3 #rlk:dash_pass if block ~ 200 ~ #rlk:low_top run return run tp @e[tag=rlk_hr_part] ~ 200.9375 ~ ~ 0
execute if block ^0.22 ^0.1 ^0.3 #rlk:dash_pass if block ^-0.22 ^0.1 ^0.3 #rlk:dash_pass unless block ^ ^-0.6 ^0.3 #rlk:dash_pass run return run tp @e[tag=rlk_hr_part] ~ 201 ~ ~ 0
function rlk:flow/cp/bump
