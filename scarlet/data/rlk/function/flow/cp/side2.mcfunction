# 곁이 좁다 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/side): 1.3칸 옆. 그것도 막혔으면 비켜야 하는 데 서 있거나 걷는 플레이어의 앞에 있을 때(#cpA 1 ..) 반대쪽, 그래도 없으면 앞장선다(flow/cp/front)
execute if score #cpS fl matches 1 positioned ^1.3 ^ ^-0.1 run function rlk:flow/cp/spot
execute if score #cpS fl matches 2 positioned ^-1.3 ^ ^-0.1 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpW fl matches 1 rotated as @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ^ ^ ^2.4 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..2.2,limit=1] run scoreboard players set #cpA fl 2
execute if score #cpO fl matches 0 if score #cpA fl matches 1.. if score #cpS fl matches 1 positioned ^-2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpA fl matches 1.. if score #cpS fl matches 2 positioned ^2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpW fl matches 1 rotated as @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:flow/cp/front
# 그래도 없는데 아직 플레이어의 앞이다(#cpA 3): 한 칸 앞만 트인 옆으로라도 비켜선다. 그대로 서면 몸이 겹치고 카메라의 바로 앞이 된다
execute if score #cpO fl matches 0 if score #cpA fl matches 2 run scoreboard players set #cpA fl 3
execute if score #cpO fl matches 0 if score #cpA fl matches 3 if score #cpS fl matches 1 positioned ^-2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpA fl matches 3 if score #cpS fl matches 2 positioned ^2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpA fl matches 3 if score #cpS fl matches 1 positioned ^2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpA fl matches 3 if score #cpS fl matches 2 positioned ^-2.1 ^ ^0.2 run function rlk:flow/cp/spot
# 플레이어가 벽 사이의 구석에 서 있고 그녀가 카메라의 앞이다(#cpA 1): 조금 뒤의 옆으로라도 비킨다
execute if score #cpO fl matches 0 if score #cpW fl matches 0 if score #cpA fl matches 1 if score #cpS fl matches 1 positioned ^2.2 ^ ^-0.9 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpW fl matches 0 if score #cpA fl matches 1 if score #cpS fl matches 2 positioned ^-2.2 ^ ^-0.9 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpW fl matches 0 if score #cpA fl matches 1 if score #cpS fl matches 1 positioned ^-2.2 ^ ^-0.9 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpW fl matches 0 if score #cpA fl matches 1 if score #cpS fl matches 2 positioned ^2.2 ^ ^-0.9 run function rlk:flow/cp/spot
