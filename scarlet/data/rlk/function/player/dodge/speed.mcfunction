# @s = 플레이어 (player/dash_move_tick). 이번 틱의 닷지 이동 속도 #dgSp tmp(칸 × 1000 / 틱), 남은 이동 틱 dashMoveT 로(round W; 원작
# dodge.mp4 에서 잰 것은 tools/dev/plan/combat/wp_progress.md):
#   1 제자리 비틀기(방향키 없음)   3틱 = 0.2 + 0.12 + 0.08 = 0.4칸(원작: 0.3 몸 높이 미만, 12프레임)
#   3 내딛는 걸음(방향키)          5틱 = 0.5 + 0.4 + 0.35 + 0.2 + 0.15 = 1.6칸(원작: 낮은 한 걸음 1.4 몸 높이, 20~25프레임)
#   4 피한 걸음(누른 쪽 · 뒤로)    4틱 = 0.54 + 0.48 + 0.36 + 0.24 = 1.62칸(사용자 12-24: 「이동 거리 -40%」; 전에는 2.7칸)
#   5 퍼펙트 닷지의 넘기           3틱 = 0.24 + 0.42 + 0.3 = 0.96칸, 이어서 느린 화면 속의 밀림 10틱 0.66칸(player/dodge/drift): 합해 1.62칸
# 예전 대쉬는 3틱 내내 1칸(3칸)이었다
execute if score #dgMv cb matches 3 run return run function rlk:player/dodge/speed3
execute if score #dgMv cb matches 4 run return run function rlk:player/dodge/speed4
execute if score #dgMv cb matches 5 run return run function rlk:player/dodge/speed5
scoreboard players set #dgSp tmp 80
execute if score @s dashMoveT matches 3 run scoreboard players set #dgSp tmp 200
execute if score @s dashMoveT matches 2 run scoreboard players set #dgSp tmp 120
