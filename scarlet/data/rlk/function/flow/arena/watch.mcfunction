# 홍련전 감시 (단계 6; 실행자 없음). 엔진의 전투(#mbLive · #mbOn · #spWait)도 사망 연출도 없이 20틱이 지나면 — 취소(test/abort ·
# rlk:reset · 몸을 잃은 리로드 등; 엔진의 취소 길 sp/won_cancel 에는 흐름 훅이 없다) — 입구로 되돌린다(flow/arena/back)
execute if score #mbLive mb matches 1 run return run scoreboard players set #flW fl 0
execute if score #mbOn mb matches 1 run return run scoreboard players set #flW fl 0
execute if score #spWait mb matches 1 run return run scoreboard players set #flW fl 0
execute if entity @a[tag=player,scores={dead=1},limit=1] run return run scoreboard players set #flW fl 0
scoreboard players add #flW fl 1
# #spOn 만 1 로 남고 전투도 기다림도 없으면(12-22b 까지의 판에서 경기장을 기다리다 저장된 월드) 갇힌 것이다: 정리하고 입구로
execute if score #flW fl matches 20.. if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #flW fl matches 20.. as @a[tag=player,limit=1] run function rlk:flow/arena/back
