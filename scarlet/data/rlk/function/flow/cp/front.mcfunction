# 좁은 길에서는 앞장선다 (at 몸의 바닥에서 플레이어가 걷는 쪽; flow/cp/side2) → #cpO 1, #cpF 4 앞질러 달린다 · 0 두 칸 반쯤 앞을 걷는다 · 2 너무 앞이다. 막힌 곁에 그대로 서면 뒤로 처지면서
# 카메라의 바로 앞이 된다. 이미 반 칸 넘게 뒤거나 플레이어의 앞도 막혔으면 보내고 뒤따른다(#cpO 0 그대로)
execute positioned ^ ^ ^-50.6 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run return 0
execute positioned ^ ^ ^2.5 unless function rlk:flow/cp/free run return 0
scoreboard players set #cpO fl 1
scoreboard players set #cpF fl 4
execute positioned ^ ^ ^52.4 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 0
execute positioned ^ ^ ^54.5 if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run scoreboard players set #cpF fl 2
tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ^ ^ ^7
