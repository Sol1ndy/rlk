# 곁의 빈 자리 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/put): 오른쪽부터. 다 막혔으면 앞쪽 옆
execute positioned ^-2.1 ^ ^0.4 if function rlk:flow/cp/free run return run function rlk:flow/cp/drop
execute positioned ^2.1 ^ ^0.4 if function rlk:flow/cp/free run return run function rlk:flow/cp/drop
execute positioned ^-1.3 ^ ^-0.1 if function rlk:flow/cp/free run return run function rlk:flow/cp/drop
execute positioned ^1.3 ^ ^-0.1 if function rlk:flow/cp/free run return run function rlk:flow/cp/drop
execute positioned ^-1 ^ ^1.6 run function rlk:flow/cp/drop
