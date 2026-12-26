# 플레이어가 서 있다: 목표는 그녀가 설 자리다 (@s = 표식, at @s; flow/cp/walk) → 1 이 틱의 걸음은 끝났다: 닿았으면 선다. 목표가 81도 넘게 옆이나 뒤면 제자리에서 돌기부터
execute if score #cpW fl matches 1 run return run function rlk:flow/cp/down
execute if entity @e[type=minecraft:marker,tag=rlk_cp_to,distance=..0.35,limit=1] run function rlk:flow/cp/set/stand
execute if score #cpSt fl matches 0 run return 1
execute facing entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.3] run scoreboard players set #cpSt fl 5
execute if score #cpSt fl matches 5 run return 1
return fail
