# 앞이 막혔다 (@s = 표식; flow/cp/step): 트인 쪽으로 30도 돌고, 여섯 틱은 그쪽으로 곧장 간다(#cpSt 4: flow/cp/past). #cpK 막힌 횟수
scoreboard players add #cpK fl 1
execute if score #cpY fl matches ..0 at @s rotated ~-40 0 store success score #cpX fl if block ^ ^0.1 ^0.9 #rlk:dash_pass
scoreboard players set #cpY fl 6
scoreboard players set #cpSt fl 4
execute if score #cpX fl matches 1 at @s rotated ~-30 0 run return run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
execute at @s rotated ~30 0 run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
