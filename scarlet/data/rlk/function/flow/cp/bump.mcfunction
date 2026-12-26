# 앞이 막혔다 (@s = 표식; flow/cp/step): 트인 쪽으로 30도 돌고, 여섯 틱은 그쪽으로 곧장 간다(#cpSt 4: flow/cp/past). #cpK 막힌 횟수
scoreboard players add #cpK fl 1
execute if score #cpY fl matches ..0 at @s rotated ~-40 0 store success score #cpX fl if block ^ ^0.1 ^0.9 #rlk:dash_pass
# 걷는 플레이어와 나란하면 달려서 먼저 지나간다: 걸으면 플레이어의 몸에 겹치고 뒤로 처진다
execute if score #cpW fl matches 1 if score #cpD fl matches 0 if score #cpH fl matches 0 run function rlk:flow/cp/set/run
scoreboard players set #cpY fl 6
scoreboard players set #cpSt fl 4
execute if score #cpX fl matches 1 at @s rotated ~-30 0 run return run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
execute at @s rotated ~30 0 run tp @e[tag=rlk_hr_part] ~ ~ ~ ~ 0
