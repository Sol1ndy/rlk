# 퍼펙트 닷지의 박자, 실제 틱 #btA (beat/clock). 세계가 도는 틱 = 0 · 4 · 8(느린 화면 ×1/4) · 10 · 12(×1/2) · 그 뒤 매 틱, 멈춘 틱 = 1 2 3 5 6 7 9 11(여덟).
# 맞지 않는 틱 1~19 = 넘는 동작이 끝날 때(18)까지. 그 사이의 세계 틱은 열하나(4 8 10 12~19)이고, 열둘째에는 늦어도 다시 닷지할 수 있다(#dashCoolHitT)
scoreboard players set #btHold cb 0
execute if score #btOn tmp matches 1 if score #btA cb matches 1..3 run scoreboard players set #btHold cb 1
execute if score #btOn tmp matches 1 if score #btA cb matches 5..7 run scoreboard players set #btHold cb 1
execute if score #btOn tmp matches 1 if score #btA cb matches 9 run scoreboard players set #btHold cb 1
execute if score #btOn tmp matches 1 if score #btA cb matches 11 run scoreboard players set #btHold cb 1
scoreboard players set #btInv cb 0
execute if score #btOn tmp matches 1 if score #btA cb matches 1..19 run scoreboard players set #btInv cb 1
function rlk:player/def/beat/apply
# 시야: 천천히 당겨지고(1 · 3 · 5틱) 세계가 풀릴 때 빠르게 돌아온다(10 · 12틱)
execute if score #btA cb matches 1 run function rlk:player/def/beat/d/fov {v:-0.04}
execute if score #btA cb matches 3 run function rlk:player/def/beat/d/fov {v:-0.07}
execute if score #btA cb matches 5 run function rlk:player/def/beat/d/fov {v:-0.1}
execute if score #btA cb matches 10 run function rlk:player/def/beat/d/fov {v:-0.04}
execute if score #btA cb matches 12 run function rlk:player/def/beat/d/a12
execute if score #btA cb matches 24.. run return run function rlk:player/def/beat/end
# 모습(화면 · 조각 · 소리)의 이번 틱
function rlk:player/def/fx/pd_tick
