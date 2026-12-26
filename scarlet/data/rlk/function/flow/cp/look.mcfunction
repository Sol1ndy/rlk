# 그녀가 어디 있나 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/think · up) → #cpW 1 플레이어가 걷는 중, #cpD 몸에서의 거리(0 3.6칸 안 · 1 7칸 · 2 18칸 · 3 더 멀다), #cpH 1 카메라보다
# 뒤, #cpS 선 쪽(축에서 반 칸 넘게 벗어났을 때 바뀐다. 카메라보다 뒤에서는 고른 쪽 그대로), #cpA 비켜야 하는 자리(1 카메라에 가깝다, 몸에 겹쳤다 · 2 몸의 바로 앞 · 3 휘두르는 칼이 닿는 데),
# #cpU 칼이나 스킬을 쓴 뒤 2초쯤 1 이상
scoreboard players operation #cpW fl = #vWk view
scoreboard players set #cpT fl 0
scoreboard players set #cpD fl 3
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..18,limit=1] run scoreboard players set #cpD fl 2
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..7,limit=1] run scoreboard players set #cpD fl 1
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..3.6,limit=1] run scoreboard players set #cpD fl 0
# 발자취는 떨어져 있을 때만
execute if score #cpD fl matches 0 run kill @e[type=minecraft:marker,tag=rlk_cp_bc]
execute if score #cpD fl matches 1.. unless entity @e[type=minecraft:marker,tag=rlk_cp_bc,distance=..0.9,limit=1] if block ~ ~0.1 ~ #rlk:dash_pass run function rlk:flow/cp/crumb
scoreboard players set #cpA fl 0
scoreboard players set #cpH fl 0
# 카메라는 몸에서 3.5칸 뒤
execute positioned ^ ^ ^-53.6 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run return run scoreboard players set #cpH fl 1
execute if score #cpD fl matches 2.. run return 0
execute if score #cpU fl matches 1.. run scoreboard players remove #cpU fl 1
execute if score @s atkCD matches 1.. run scoreboard players set #cpU fl 4
execute if score #id sk matches 1.. run scoreboard players set #cpU fl 4
execute positioned ^50.5 ^ ^ if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpS fl 1
execute positioned ^-50.5 ^ ^ if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpS fl 2
# 앞으로 걷는 중에 카메라의 바로 앞이다(1.7칸 넘게 뒤, 축에서 1.5칸 안)
execute if score #cpW fl matches 1 if predicate rlk:in_f positioned ^ ^ ^-51.7 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] positioned ^51.5 ^ ^51.7 unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] positioned ^-103 ^ ^ unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpA fl 1
execute if score #cpW fl matches 1 run return 0
# 몸에 겹쳤거나, 몸보다 1.2칸 넘게 뒤에 서 있으면 비킨다(모자가 화면의 아래쪽을 크게 가린다)
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..1,limit=1] run return run scoreboard players set #cpA fl 1
execute positioned ^ ^ ^-51.2 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run return run scoreboard players set #cpA fl 1
execute positioned ^ ^ ^1.5 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..1.4,limit=1] run return run scoreboard players set #cpA fl 2
execute if score #cpU fl matches 1.. if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..2.9,limit=1] run scoreboard players set #cpA fl 3
