# 막힌 것을 비켜 간다 (@s = 표식, at @s; flow/cp/act, #cpSt 4): flow/cp/bump 이 튼 쪽으로 여섯 틱을 곧장
execute if score #cpC fl matches 1 run function rlk:boss/scarlet/rig/c/op_walk/run
execute if score #cpC fl matches 2 run function rlk:boss/scarlet/rig/c/op_run/run
scoreboard players remove #cpY fl 1
execute if score #cpY fl matches ..0 run scoreboard players operation #cpSt fl = #cpC fl
execute if score #cpC fl matches 2 positioned ^ ^ ^0.34 run return run function rlk:flow/cp/step
execute positioned ^ ^ ^0.2159 run function rlk:flow/cp/step
