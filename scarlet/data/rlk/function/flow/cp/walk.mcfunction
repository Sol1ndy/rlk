# 걷기의 한 틱 (@s = 표식, at @s; flow/cp/act): 플레이어의 걸음과 같은 0.2159칸(동작 op_walk 의 발과 같다). 몸을 목표(rlk_cp_to) 쪽으로 돌리면서 언제나 보는 쪽으로만 나아간다(발이 옆으로 미끄러지지
# 않는다): 보는 쪽과 목표 쪽을 3 : 1 로 섞은 쪽으로, 한 틱에 18도까지. #cpQ 1 잰걸음 · 2 느린 걸음
function rlk:boss/scarlet/rig/c/op_walk/run
execute unless score @s hrRigT matches 1..5 unless score @s hrRigT matches 7..11 unless score @s hrRigT matches 13.. run function rlk:flow/cp/foot
execute unless score #vWk view matches 1 if function rlk:flow/cp/near run return 0
execute if score #cpQ fl matches 0 facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^3 facing entity @s feet facing ^ ^ ^-1 positioned as @s positioned ^ ^ ^0.2159 run return run function rlk:flow/cp/step
execute if score #cpQ fl matches 1 facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^3 facing entity @s feet facing ^ ^ ^-1 positioned as @s positioned ^ ^ ^0.27 run return run function rlk:flow/cp/brisk
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^3 facing entity @s feet facing ^ ^ ^-1 positioned as @s positioned ^ ^ ^0.1619 run function rlk:flow/cp/slow
