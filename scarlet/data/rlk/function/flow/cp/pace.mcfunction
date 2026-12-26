# 걷는 플레이어의 곁 (at 그 자리의 바닥에서 플레이어가 걷는 쪽; flow/cp/spot) → #cpO 1, #cpF 그녀가 그 자리보다 0 나란하다 · 1 앞 · 2 세 칸 넘게 앞 · 3 반 칸 넘게 뒤 · 4 두 칸 반 넘게 뒤.
# 늦추거나 서두르거나 달리기 시작했으면 조금 더 나란해질 때까지다. 목표는 언제나 그녀의 앞에 둔다(나란히 가면서 닿지 않는다)
execute positioned ^ ^ ^1 unless function rlk:flow/cp/free run return 0
scoreboard players set #cpO fl 1
scoreboard players set #cpF fl 0
execute positioned ^ ^ ^50.8 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 1
execute if score #cpQ fl matches 2 positioned ^ ^ ^50.5 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 1
execute positioned ^ ^ ^53.4 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 2
execute positioned ^ ^ ^-50.5 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 3
execute if score #cpQ fl matches 1 positioned ^ ^ ^-50.4 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 3
execute positioned ^ ^ ^-52.6 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 4
execute if score #cpSt fl matches 2 positioned ^ ^ ^-51.2 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 4
execute if score #cpF fl matches 1..2 run return run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ^ ^ ^6.5
tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ^ ^ ^3.5
