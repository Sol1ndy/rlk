# 설 자리 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/think · up): 그녀가 있는 쪽으로 두 칸, 플레이어와 나란히(조금이라도 뒤면 카메라에 가까워 화면을 크게 차지한다). 플레이어가 칼을
# 쓰는 동안은 세 칸 넘게 옆. 곁이 막혔으면 flow/cp/side2, 그래도 없으면 #cpO 0
scoreboard players set #cpO fl 0
execute if score #cpU fl matches 1.. if score #cpS fl matches 1 positioned ^3.4 ^ ^-0.2 run function rlk:flow/cp/spot
execute if score #cpU fl matches 1.. if score #cpS fl matches 2 positioned ^-3.4 ^ ^-0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpS fl matches 1 positioned ^2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 if score #cpS fl matches 2 positioned ^-2.1 ^ ^0.2 run function rlk:flow/cp/spot
execute if score #cpO fl matches 0 run function rlk:flow/cp/side2
execute if score #cpH fl matches 1 run function rlk:flow/cp/lane
