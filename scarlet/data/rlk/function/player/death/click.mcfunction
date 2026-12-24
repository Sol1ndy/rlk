# 좌클릭 (@s = 플레이어). 사망 연출 중의 모든 좌클릭이 여기로 온다: 눈을 감싼 인터랙션(player/death/int_click)이나 눈앞의 입력 실드(combat/on_attack 의 가드 줄)에서
# 쓰러지는 중 · 돌아가는 중 · 버튼이 아직 반응하지 않는 동안의 클릭은 아무 일도 하지 않는다
execute unless score @s dthP matches 2 run return 0
execute if score @s dthT < #dthBtn tmp run return 0
execute if score #dthHov tmp matches 1 run return run function rlk:player/death/back
# 포인터가 아직 버튼 밖: 이 클릭의 시선이 몇 틱 뒤에 올 수 있으므로 잠깐 기억한다(player/death/ui_tick)
scoreboard players set #dthCk tmp 5
