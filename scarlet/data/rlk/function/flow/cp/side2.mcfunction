# 곁이 좁다 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/side): 1.3칸 옆. 그것도 막혔는데 비켜야 하는 데 서 있으면 반대쪽
execute if score #cpS fl matches 1 positioned ^1.3 ^ ^-0.1 run function rlk:flow/cp/spot
execute if score #cpS fl matches 2 positioned ^-1.3 ^ ^-0.1 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpA fl matches 1.. if score #cpS fl matches 1 positioned ^-2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpA fl matches 1.. if score #cpS fl matches 2 positioned ^2.1 ^ ^0.2 run function rlk:flow/cp/spot
