# 사망 연출 중의 시점 (@s = 플레이어; view/tick 이 view/hold 대신 부른다 — F5 만, 개발자 모드는 view/fps_tick 그대로)
# 1단계(쓰러지는 중): 카메라는 아바타 위 받침에 그대로 — 받침 · 탑승 유지(view/ride_tick)만 하고 이동 · 조준 · 피격 감지는 쉰다
execute if score @s dthP matches 1 if entity @e[tag=rlk_av,limit=1] run return run function rlk:view/ride_tick
# 2단계(사망 공간): 플레이어 자신의 눈(받침은 player/death/seat 이 돌본다). 검은 화면이 걷힌 뒤(vBig 0) 조준점 — 선택 공간과 같은 규칙(view/sel_xhair)
execute if score @s dthP matches 2 run function rlk:view/sel_xhair
