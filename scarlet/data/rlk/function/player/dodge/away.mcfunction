# @s = 플레이어 (player/def/dg_refund: 이번 닷지 도장이 처음으로 공격을 피했다 — 퍼펙트 · 넓은 닷지; 도장 하나에 한 번). 닷지의 걸음을 피한 걸음으로 바꾼다: player/dodge/way 가
# 방금 정한 쪽으로 1.62칸(사용자 12-24: 누르고 있는 쪽으로, 거리는 2.7칸의 60 %). 퍼펙트 닷지의 넘는 동작(클립 pdodge = 12)이 이 틱에 시작됐으면 느린 화면의 시간표에 나눠
# 옮기고(도약 3틱 player/dodge/speed5 + 밀림 10틱 player/dodge/drift), 아니면 4틱에 옮긴다(player/dodge/speed4)
execute unless entity @e[tag=rlk_body,limit=1] run return 0
# 닷지 뒤에 낸 다른 행동(평타 · 스킬)이 이미 돌고 있으면 그대로 둔다: 걸음도 동작도 없다
execute if score @s pmClip matches 1.. unless score @s pmClip matches 8..10 unless score @s pmClip matches 12 run return 0
# 걷던 속도가 이 걸음에 더해지거나 깎지 않게
execute if entity @e[tag=rlk_av,limit=1] run function rlk:view/stop_h
scoreboard players set #dgMv cb 4
execute if score #btK cb matches 2 if score #btA cb matches 0 if score @s pmClip matches 12 run scoreboard players set #dgMv cb 5
function rlk:player/dodge/len
execute if score #dgMv cb matches 5 run scoreboard players set #dgDr cb 10
# 아바타: 피하는 동작(dash_b · dash_l). 퍼펙트 닷지는 그 틱에 넘는 동작이 시작됐다
execute if score #btK cb matches 2 if score #btA cb matches 0 run return 0
function rlk:char/motion/dash_b
