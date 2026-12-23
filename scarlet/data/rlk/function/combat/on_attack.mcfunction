# 플레이어 좌클릭(공격) (@s = 공격한 플레이어). atkStrike/몹 실드 클릭 또는 발전과제(몹 직타)에서 호출
advancement revoke @s only rlk:attack
# round D (레인 DS): 사망 연출 중의 좌클릭은 사망 공간의 버튼만 누른다(player/death/click; 쓰러지는 중에는 아무 일도 하지 않음)
execute if score @s dthP matches 1.. run return run function rlk:player/death/click
# 스킬 중의 좌클릭은 기억했다가 풀리는 틱에 친다(combat/buffer)
execute if score @s pmMoveLock matches 1 if score #id sk matches 1.. run scoreboard players operation @s atkBuf = #atkBufT tmp
execute if score @s pmMoveLock matches 1 run return 0
# 방금 UI 를 누른 클릭의 두 번째 인식은 무시
execute if score @s uiCd matches 1.. run return 0
# 공격 가능: 개발자 모드이거나, 기본공격 아이템(핫바 0번)을 들고 있을 때만
scoreboard players set #canAtk tmp 0
execute if score @s devMode matches 1 run scoreboard players set #canAtk tmp 1
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{role:"attack"}}] run scoreboard players set #canAtk tmp 1
execute if score #canAtk tmp matches 0 run return 0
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
