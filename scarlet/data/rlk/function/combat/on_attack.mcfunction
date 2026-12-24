# 플레이어 좌클릭(공격) (@s = 공격한 플레이어). atkStrike/몹 실드 클릭 또는 발전과제(몹 직타)에서 호출
advancement revoke @s only rlk:attack
# round D (레인 DS): 사망 연출 중의 좌클릭은 사망 공간의 버튼만 누른다(player/death/click: 가상 마우스 포인터가 올라가 있을 때; 쓰러지는 중에는 아무 일도 하지 않음)
execute if score @s dthP matches 1.. run return run function rlk:player/death/click
# 누른 순간의 이동 키(기다렸다가 나가는 타의 방향: combat/face)
function rlk:combat/key_mem
# 스킬 중의 좌클릭은 기억했다가 풀리는 틱에 친다(combat/buffer)
execute if score @s pmMoveLock matches 1 if score #id sk matches 1.. run scoreboard players operation @s atkBuf = #atkBufT tmp
execute if score @s pmMoveLock matches 1 run return 0
# 손에 무엇을 들었는지는 보지 않는다: 어느 핫바 칸이 골라져 있어도(빈칸 · 블록이어도) 친다. 아바타가 드는 칼은 늘 첫째 칸의 무기다
# 틱당 한 번만: 한 클릭을 입력 실드 둘과 발전과제가 거듭 알릴 수 있다
execute store result score #now tmp run time query gametime
execute if score @s swungAt = #now tmp run return 0
scoreboard players operation @s swungAt = #now tmp
# 1인칭(개발자 모드): 이 클릭보다 먼저 들어온 점프(평타 사이 간격, 통계 swJump)는 클릭 전에 반영해 이번 평타를 1타로(player/swing/jump).
# 휘두르는 중(swHold)에 들어온 점프는 지연으로 새어 나온 것이라 player/swing/tick 이 버린다.
execute if score @s swJump matches 1.. unless score @s swHold matches 1 if entity @s[tag=rlk_body] run function rlk:player/swing/jump
# 지금 칠 수 없으면(앞 타의 간격 · 닷지 이동 중) 선입력: #atkBufT 틱 동안 기억하고, 칠 수 있게 된 첫 틱에 친다(combat/buffer)
execute if score @s atkCD matches 1.. run return run scoreboard players operation @s atkBuf = #atkBufT tmp
execute if score @s dashMoveT matches 1.. run return run scoreboard players operation @s atkBuf = #atkBufT tmp
function rlk:combat/request
