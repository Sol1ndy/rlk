# 서서 치는 타의 한 걸음 (@s = 플레이어; combat/request, 몸은 이미 조준선을 봄): 앞의 적이 사거리 밖이면 다가가며 친다(player/nudge).
#   앞(몸의 앞 180도)의 가장 가까운 적까지 — 2.2칸 안: 제자리 · 3.2칸 안: 0.6칸 · 5칸 안: 1.2칸 · 적 없음: 0.3칸(3틱). 보스 몸 앞에서는 멈춘다(player/step_body)
scoreboard players set #nSpd tmp 1
scoreboard players set #nT tmp 3
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ^ ^ ^2.6 if entity @e[tag=rlk_mob,distance=..2.6] run scoreboard players set #nSpd tmp 4
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ^ ^ ^1.7 if entity @e[tag=rlk_mob,distance=..1.7] run scoreboard players set #nSpd tmp 2
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ^ ^ ^1.1 if entity @e[tag=rlk_mob,distance=..1.1] run return 0
function rlk:player/nudge
# 첫 걸음은 누른 이 틱에. 클릭은 보통 이 틱의 함수들보다 먼저 들어와(발전과제) 이 틱의 player/tick 이 걷는다; 선입력은 그 뒤에 시작하므로(#ptk) 여기서
execute if score #ptk tmp matches 1 if score @s stepT matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/step_move_tick
