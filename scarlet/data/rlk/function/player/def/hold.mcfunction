# 막기 (@s = 플레이어, at @s; player/def/input 의 끝: F 를 누르고 있는 동안(#kH) 매 틱, 뗀 뒤에는 할 일이 남은 동안(#gdA)). 사용자 12-26: 「패링 키 꾹 누르고 있으면 막기 상태로 유지되도록
# 해줘. 이동속도 50% 감소 걸리게 하고」. 누른 순간의 패링은 player/f_key 가 한다. 여기는 누르고 있는 동안의 걸음 · 자세와, 막기가 서 있는지만 정한다
# #gdO view 1 = 막기가 서 있다: 패링의 창 밖에서 온 공격을 막는다(player/def/judge2 → block) · #gdV view 걷는 속도의 %(view/move 가 곱한다)
# 속도: 누른 틱부터 세 틱에 반으로, 뗀 틱부터 세 틱에 제 속도로(화면이 덜컥하지 않게)
execute if score #kH view matches 1 if score #gdV view matches 51.. run scoreboard players remove #gdV view 17
execute if score #kH view matches 0 if score #gdV view matches ..99 run scoreboard players add #gdV view 17
execute if score #gdV view matches ..49 run scoreboard players set #gdV view 50
execute if score #gdV view matches 101.. run scoreboard players set #gdV view 100
# 막기
scoreboard players set #gdO view 0
execute if score #kH view matches 1 run function rlk:player/def/hold_can
execute if score #gdO view matches 1 run function rlk:player/def/hold_up
execute if score #gdO view matches 0 if score @s pmClip matches 31 run function rlk:player/def/hold_off
# 다음 틱에도 할 일이 있는가: 속도가 돌아오고 든 칼을 내릴 때까지
scoreboard players set #gdA view 0
execute if score #kH view matches 1 run scoreboard players set #gdA view 1
execute if score #gdV view matches ..99 run scoreboard players set #gdA view 1
execute if score @s pmClip matches 31 run scoreboard players set #gdA view 1
