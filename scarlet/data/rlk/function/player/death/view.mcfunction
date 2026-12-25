# 사망 연출 중의 시점 (@s = 플레이어; view/tick 이 view/hold 대신 부른다 — F5 만, 개발자 모드는 view/fps_tick 그대로)
# 1단계(쓰러지는 중): 카메라는 아바타 위 받침에 그대로 — 받침 · 탑승 유지(view/ride_tick)만 하고 이동 · 조준 · 피격 감지는 쉰다
execute if score @s dthP matches 1 if entity @e[tag=rlk_av,limit=1] run return run function rlk:view/ride_tick
# 흰 방으로 가는 중(화면이 하얘지는 동안: settings/room/p1)도 같다. 방에 있는 동안은 아래처럼 플레이어 자신의 눈이다
execute if score @s dthP matches 5 if entity @e[tag=rlk_av,limit=1] run return run function rlk:view/ride_tick
# 2단계(사망 공간): 플레이어 자신의 눈(받침은 player/death/seat 이 돌본다). 버튼은 가상 마우스 포인터로 고르므로 조준점은 없다(player/ptr/tick)
