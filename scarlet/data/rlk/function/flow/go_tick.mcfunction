# 기다리는 먼 이동(flow/go; 실행자 없음, flow/tick). 플레이어가 사망 연출 · 바닐라 사망 중이면 취소(돌아올 자리는 flow/on_death 가 정한다),
# 아니면 목적지 청크가 읽혔는지 보고 옮긴다(flow/go_try)
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run return run scoreboard players set #flGo fl 0
execute if entity @a[tag=player,scores={dead=1},limit=1] run return run scoreboard players set #flGo fl 0
# 홍련전이 시작되었으면(flow/arena/enter) 플레이어의 자리는 엔진(mboss/tp_in)이 맡는다
execute if score #spOn mb matches 1 run return run scoreboard players set #flGo fl 0
scoreboard players add #flGoT fl 1
execute as @a[tag=player,limit=1] run function rlk:flow/go_try with storage rlk:flow go
