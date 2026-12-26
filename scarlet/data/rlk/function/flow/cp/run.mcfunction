# 달리기의 한 틱 (@s = 표식, at @s; flow/cp/act): 걷기와 같고 0.34칸(동작 op_run 의 발과 같다). 목표에 거의 닿았으면 그다음 발자취로, 그녀의 자리면 걸어서
function rlk:boss/scarlet/rig/c/op_run/run
execute unless score @s hrRigT matches 1..4 unless score @s hrRigT matches 6..9 unless score @s hrRigT matches 11.. run function rlk:flow/cp/foot
# 카메라를 휙 돌려 그 바로 앞이 되었다(1.7 ~ 3.6칸 뒤, 축에서 1.5칸 안): 지나갈 때까지 선다(flow/cp/look 의 #cpA 1 과 같다)
execute if score #cpW fl matches 1 as @a[tag=player,limit=1] if predicate rlk:in_f at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 positioned ^ ^ ^-53.6 unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] positioned ^ ^ ^1.9 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] positioned ^51.5 ^ ^51.7 unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] positioned ^-103 ^ ^ unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpA fl 1
execute if score #cpA fl matches 1 if score #cpW fl matches 1 run return run function rlk:flow/cp/set/stand
execute if entity @e[type=minecraft:marker,tag=rlk_cp_to,distance=..1.5,limit=1] run function rlk:flow/cp/reach
execute if score #cpSt fl matches 2 facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^3 facing entity @s feet facing ^ ^ ^-1 positioned as @s positioned ^ ^ ^0.34 run return run function rlk:flow/cp/step
execute if score #cpSt fl matches 1 facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^3 facing entity @s feet facing ^ ^ ^-1 positioned as @s positioned ^ ^ ^0.2159 run function rlk:flow/cp/step
