# @s = 플레이어, at @s rotated ~ 0. 닷지 이동 한 틱: 이번 틱의 속도(player/dodge/speed)만큼 옮긴다(player/dodge/step)
function rlk:player/dodge/speed
function rlk:player/dodge/step
scoreboard players remove @s dashMoveT 1
# 발밑의 먼지(퍼펙트 닷지는 땅을 박찬 첫 틱에만: 그 뒤는 공중이다)
execute if score #dgMv cb matches 5 unless score @s dashMoveT matches 2 run return 0
execute at @e[tag=rlk_body,limit=1] run particle minecraft:cloud ~ ~0.1 ~ 0.08 0.02 0.08 0.005 1
