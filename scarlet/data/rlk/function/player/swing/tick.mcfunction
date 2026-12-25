# 평타를 휘두르는 동안의 잠금 (@s = 플레이어). rlk:tick 이 매 틱 view/tick 보다 먼저 부른다: view/move(숄더뷰)와 1인칭 속성 수정자가 이 틱의 같은 값을 쓴다.
# swHold 1 = 휘두르는 중: 걷기와 점프를 하지 않는다(사용자 12-24: 「공격 중에는 이동이 안 되게 해」; view/cut). 타를 시작한 순간부터 그 동작이 이동 키에 길을 내주는
#   틱(pmOut: 8 · 8 · 9 · 15)의 앞까지. 그 전에 다음 타 · 닷지 · 패링 · 스킬은 언제나처럼 나간다(다음 타는 간격 atkCD 가 끝난 뒤부터).
#   닷지(player/dash_go) · 패링(player/def/press)은 atkCD 를 0으로 만들고 동작도 바꾸므로 바로 풀린다.
# 이벤트에 기대지 않고 매 틱 다시 구하므로, 놓친 이벤트나 사라진(또는 남은) 수정자가 있어도 다음 틱에 맞춰진다.
scoreboard players set #swHold tmp 0
execute if score @s atkCD matches 1.. run scoreboard players set #swHold tmp 1
# 이 틱에 보일 동작의 틱(이 줄은 char/motion/tick 보다 먼저 돈다): 앞 틱의 pmTick + 1, 히트 스톱(pmHs)이면 그대로
scoreboard players operation #swE tmp = @s pmTick
execute unless score @s pmHs matches 1.. run scoreboard players add #swE tmp 1
execute if score @s pmClip matches 1..4 if score #swE tmp < @s pmOut run scoreboard players set #swHold tmp 1
# 퍼펙트 닷지의 동작(클립 12)도 같다: 옮기는 것은 닷지의 걸음(player/dodge/speed5 · drift)뿐이고, 동작이 이동 키에 길을 내주는 틱부터 걷는다
execute if score @s pmClip matches 12 unless entity @s[tag=rlk_body] if score #swE tmp < @s pmOut run scoreboard players set #swHold tmp 1
# 쉬는 상태(사망 · 지도 화면 · 선택 공간 · 보스 연출 카메라)에서는 풀린다
execute if score @s dead matches 1 run scoreboard players set #swHold tmp 0
scoreboard players operation @s swHold = #swHold tmp
# 1인칭(개발자 모드, 몸 = 플레이어): 점프 힘 ×0 (수정자 rlk:swing_hold)만 붙이고, 걷기는 제 속도 그대로다. 이동 속도 속성은 건드리지 않는다:
# 바닐라 클라이언트는 시야(FOV)를 (이동 속도 ÷ 걷기 속도 + 1) ÷ 2 배로 바꾸므로, 이동 속도를 낮추면 휘두를 때마다 화면이 확대된다.
# 매 틱 다시 붙이거나 뗀다: 이미 있는 수정자의 add 와 없는 수정자의 remove 는 아무것도 바꾸지 않으므로, 사라진 수정자는 다시
# 붙고 남은 수정자는 떨어진다.
scoreboard players set #swMod tmp 0
execute if score @s swHold matches 1 if entity @s[tag=rlk_body] run scoreboard players set #swMod tmp 1
execute if score #swMod tmp matches 1 run attribute @s minecraft:jump_strength modifier add rlk:swing_hold -1 add_multiplied_total
execute if score #swMod tmp matches 0 run attribute @s minecraft:jump_strength modifier remove rlk:swing_hold
# D12 판(휘두르는 동안 정지)이 저장해 둔 이동 속도 수정자 rlk:swing_hold 를 한 번만 지운다(그 판에서 휘두르는 중에 저장하고
# 나갔으면 남아 있어 걷지 못함). 지운 플레이어에게는 태그 rlk_sw13 을 붙여 다시 하지 않는다.
execute unless entity @s[tag=rlk_sw13] run function rlk:player/swing/legacy
# 1인칭 점프(통계 swJump): 평타 사이 간격에서 뛰면 다음 평타는 1타부터. 휘두르는 동안 들어온 점프(수정자가 클라이언트에 닿기 전
# 지연으로 뛴 경우)는 무시한다. 클릭보다 먼저 들어온 점프는 combat/on_attack 이 클릭 전에 처리한다. 숄더뷰 점프는 view/move.
execute if score @s swJump matches 1.. if score @s swHold matches 0 if entity @s[tag=rlk_body] run function rlk:player/swing/jump
scoreboard players set @s swJump 0
