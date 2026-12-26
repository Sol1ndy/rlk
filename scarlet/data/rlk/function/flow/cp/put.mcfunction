# 플레이어의 곁에 바로 세운다 (@s = 표식; flow/cp/think, 먼 이동(flow/tp) 뒤 · flow/cp/on): 화면이 가려져 있거나 막 바뀐 때다. 몸이 아직 없으면 다음에
execute unless entity @e[tag=rlk_body,limit=1] run return run scoreboard players set #cpP fl -1
scoreboard players set #cpP fl 0
scoreboard players set #cpO fl 0
scoreboard players set #cpD fl 0
kill @e[type=minecraft:marker,tag=rlk_cp_bc]
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 run function rlk:flow/cp/put_at
function rlk:flow/cp/set/stand
