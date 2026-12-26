# 걷는 플레이어와 나란히 (@s = 표식, at @s; flow/cp/choose): 걸음을 맞춘다. 멀리 앞이면 서서 기다리고 멀리 뒤면 달린다. 카메라의
# 바로 앞이면(#cpA 1) 플레이어가 지나가 카메라보다 뒤가 될 때까지 선다. 81도 넘게 다른 데를 보고 있으면 돌기부터
execute if score #cpA fl matches 1 run return run function rlk:flow/cp/set/halt
execute if score #cpF fl matches 2 run return run function rlk:flow/cp/set/halt
scoreboard players set #cpQ fl 0
execute if score #cpF fl matches 1 run scoreboard players set #cpQ fl 2
execute if score #cpF fl matches 3 run scoreboard players set #cpQ fl 1
execute if score #cpF fl matches 4 run function rlk:flow/cp/set/run
execute unless score #cpF fl matches 4 run function rlk:flow/cp/set/walk
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.3] run scoreboard players set #cpSt fl 5
