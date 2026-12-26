# 곧바로 다시 생각한다 (@s = 표식, at @s; flow/cp/act: 플레이어가 막 걷기 시작했다 · 달려서 따라가거나 기다리는데 섰다, flow/cp/wheel: 다 돌았다): 네 번에 나누지 않고 한 번에(늦게 나서면 카메라 바로 앞에서
# 따라가게 된다). 막 먼 이동을 했으면(#cpP -1) 먼저 곁에 선다
execute if score #cpP fl matches -1 run return 0
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 run function rlk:flow/cp/look
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 run function rlk:flow/cp/side
function rlk:flow/cp/choose
scoreboard players set #cpP fl 0
