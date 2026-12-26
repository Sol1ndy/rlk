# 어디로 갈지 (@s = 표식, at @s; flow/cp/act, 세 틱에 한 번): 네 번에 나누어 한 가지씩(#cpP 1 어디 있나 · 2 설 자리 · 3 선다, 걷는다, 달린다 · 4 손목). -1 이면(먼 이동: flow/tp) 플레이어의 곁에 바로 선다
scoreboard players set #cpB fl 0
scoreboard players add #cpP fl 1
execute if score #cpP fl matches 4.. run return run function rlk:flow/cp/wrist
execute if score #flZs fl matches 1 if score #cpP fl matches 1.. run return run function rlk:flow/cp/aside
# 나란히 걷는데 플레이어가 막 섰다: 네 틱 뒤에 스스로 보고 선다(flow/cp/down)
execute if score #cpP fl matches 1 if score #cpW fl matches 1 if score #cpSt fl matches 1 unless score #vWk view matches 1 run return run scoreboard players set #cpP fl 0
execute if score #cpP fl matches 3 run return run function rlk:flow/cp/choose
# 몸의 바닥에서, 카메라가 보는 쪽으로
execute if score #cpP fl matches 2 as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 run return run function rlk:flow/cp/side
execute if score #cpP fl matches 1 as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 run return run function rlk:flow/cp/look
execute if score #cpP fl matches ..0 run function rlk:flow/cp/put
