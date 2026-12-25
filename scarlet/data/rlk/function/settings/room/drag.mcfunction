# 잡고 있는 틱 (settings/room/turn) → #wdDy · #wdDp tmp = 이 틱에 돌릴 각도. #ptD tmp = 이 틱의 좌우, #ptPit - #wdP0 = 위아래(1/100도)
scoreboard players operation #wdDy tmp = #ptD tmp
# (잡은 뒤 둘째 ~ 여덟째 틱에 시선이 움직인 만큼을 모은다: settings/room/let 이 끈 것인지 늦게 온 클릭인지 가린다)
execute if score #wdLen tmp matches 2..8 if score #wdDy tmp matches 0.. run scoreboard players operation #wdMv tmp += #wdDy tmp
execute if score #wdLen tmp matches 2..8 if score #wdDy tmp matches ..-1 run scoreboard players operation #wdMv tmp -= #wdDy tmp
scoreboard players operation #wdDy tmp *= #wdK tmp
scoreboard players operation #wdDy tmp /= #10 tmp
scoreboard players operation #wdPy tmp += #wdDy tmp
scoreboard players operation #wdDp tmp = #ptPit tmp
scoreboard players operation #wdDp tmp -= #wdP0 tmp
execute if score #wdLen tmp matches 2..8 if score #wdDp tmp matches 0.. run scoreboard players operation #wdMv tmp += #wdDp tmp
execute if score #wdLen tmp matches 2..8 if score #wdDp tmp matches ..-1 run scoreboard players operation #wdMv tmp -= #wdDp tmp
scoreboard players operation #wdDp tmp *= #wdK tmp
scoreboard players operation #wdDp tmp /= #10 tmp
scoreboard players operation #wdPp tmp += #wdDp tmp
# 신호가 온 틱(#wdGap 0): 모인 만큼 모두. 비어 있는 틱: 놓은 것일 수 있다 — 가던 빠르기로만 잇고, 시선이 움직인 것은 모아 두었다가 신호가 다시 오면 따라잡는다
scoreboard players operation #wdDy tmp = #wdVy tmp
scoreboard players operation #wdDp tmp = #wdVp tmp
execute if score #wdGap tmp matches 0 run scoreboard players operation #wdDy tmp = #wdPy tmp
execute if score #wdGap tmp matches 0 run scoreboard players operation #wdDp tmp = #wdPp tmp
# 표시의 보간은 가까운 쪽으로 돈다: 한 틱에 150도까지
execute if score #wdDy tmp matches 15001.. run scoreboard players set #wdDy tmp 15000
execute if score #wdDy tmp matches ..-15001 run scoreboard players set #wdDy tmp -15000
scoreboard players operation #wdPy tmp -= #wdDy tmp
scoreboard players operation #wdPp tmp -= #wdDp tmp
execute if score #wdGap tmp matches 1.. run return 0
scoreboard players set #wdPy tmp 0
# 놓을 때의 빠르기: 지금 것과 앞의 것의 가운데
scoreboard players operation #wdVy tmp += #wdDy tmp
scoreboard players operation #wdVy tmp /= #2 tmp
scoreboard players operation #wdVp tmp += #wdDp tmp
scoreboard players operation #wdVp tmp /= #2 tmp
