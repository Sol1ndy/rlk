# 오버 드라이브의 공격 속도 (@s = 플레이어; player/tick 의 끝, 평타가 도는 매 틱 = atkCD 가 1 이상이거나 막 0 이 된 틱, cboIdle 1 이하): #odA 에 #odS 씩 쌓아 100 이 되면 평타의 시계(간격 · 판정까지 남은 틱)와 클립, 칼빛이 한 틱 더 간다.
# 셋이 함께 가므로 판정은 늘 칼이 닿는 자세의 틱에 들어간다. 간격(atkCD)은 히트 스톱으로 선 틱에도 흐르므로 그 틱에도 쌓고, 쓰는 것은 다음 틱이다
scoreboard players operation #odA sk += #odS sk
execute if score #pmHold tmp matches 1 if score @s pmClip matches 1..4 run return 0
# 막 0 이 된 틱에는 더 줄일 것이 없다: 쌓인 것은 이어지는 타가 쓴다
execute if score @s atkCD matches ..0 run return 0
execute unless score #odA sk matches 100.. run return 0
scoreboard players remove #odA sk 100
execute if score @s atkCD matches 1.. run scoreboard players remove @s atkCD 1
execute if score @s pmClip matches 1..4 run function rlk:char/motion/clip/tick
# 걸음과 몸 돌리기도 한 틱 더
execute if score @s pmClip matches 1..4 run function rlk:combat/lunge_tick
execute if score @s pmTrn matches 1.. run function rlk:char/motion/turn/cut
execute if entity @e[tag=rlk_av,limit=1] run function rlk:char/motion/yaw
execute if score @s pmArcT matches 1.. run function rlk:char/motion/arc/tick
execute if score @s pmClip matches 1..4 run function rlk:char/motion/arc/cue
execute if score @s atkHit matches 1.. run function rlk:combat/hit_tick
