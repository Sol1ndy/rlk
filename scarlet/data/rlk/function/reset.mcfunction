# 게임 리셋 (사용: /function rlk:reset) — 플레이어 스탯 · 상태 초기화
# 진행 중인 홍련 전투가 있으면 먼저 정리한다(보상 · 훅 없음)
execute if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #mbLive mb matches 1 run function rlk:mboss/cleanup
execute as @a[tag=player] run function rlk:player/reset_one
tellraw @a [{"text":"[리셋] ","color":"red","bold":true},{"text":"게임이 초기화되었습니다.","color":"gray"}]
