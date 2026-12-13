# 좌클릭 (@s = 플레이어; combat/on_attack 의 가드 줄 — 사망 연출 중의 모든 좌클릭이 여기로 온다 —, 개발자 모드는 player/death/int_click)
# 쓰러지는 중 · 돌아가는 중 · 버튼이 아직 반응하지 않는 동안의 클릭은 아무 일도 하지 않는다. 한 번의 클릭이 두 길로 잇따라 들어오므로 몇 틱은 무시
execute unless score @s dthP matches 2 run return 0
execute if score @s dthT < #dthBtn tmp run return 0
execute if score #dthCd tmp matches 1.. run return 0
scoreboard players set #dthCd tmp 4
execute if score #dthHov tmp matches 1 run return run function rlk:player/death/awaken
execute if score #dthHov tmp matches 2 run return run function rlk:player/death/back
