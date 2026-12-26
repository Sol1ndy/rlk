# 아주 멀거나 길을 잃었다 (@s = 표식, at @s; flow/cp/trail) → 1 옮겼다 · 실패. 카메라보다 뒤이거나 서른두 칸 넘게 떨어져 보이지 않을 때만, 카메라 뒤의 발자취 위로. 발자취가 없으면
# 카메라 뒤 양옆의 트인 자리로
execute unless score #cpH fl matches 1 at @e[tag=rlk_body,limit=1] if entity @s[distance=..32] run return fail
scoreboard players set #cpO fl 0
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 positioned ^ ^ ^-9 at @e[type=minecraft:marker,tag=rlk_cp_bc,distance=..3.5,sort=nearest,limit=1] facing entity @e[tag=rlk_body,limit=1] feet run function rlk:flow/cp/drop
execute if score #cpO fl matches 0 as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 positioned ^-1.6 ^ ^-4 if function rlk:flow/cp/free positioned ^-0.6 ^ ^-3 if function rlk:flow/cp/free run function rlk:flow/cp/drop
execute if score #cpO fl matches 0 as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 positioned ^1.6 ^ ^-4 if function rlk:flow/cp/free positioned ^0.6 ^ ^-3 if function rlk:flow/cp/free run function rlk:flow/cp/drop
execute if score #cpO fl matches 0 run return fail
scoreboard players set #cpK fl 0
scoreboard players set #cpY fl 0
return 1
