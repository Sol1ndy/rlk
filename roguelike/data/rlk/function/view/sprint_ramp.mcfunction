# round Y (사용자 11-30: 「비전투 시 달리기 속도 증가가 어색해」). @s = 플레이어 (view/move: 달리기 배율을 쓰는 틱 — 앞으로 가며 달리기 키,
# 휘두르는 중이 아님; #spM view = 이번 틱의 목표 배율 %, #sp view = 걷는 속도). 지금 배율 #spR view 를 목표 쪽으로 한 틱에 #viewSprintAcc tmp
# (%p; 0 이하면 가속 없이 바로 목표)만큼만 옮기고 속도에 곱한다. #spRk view 1 = 이번 틱에 달렸다(view/move 가 다음 틱 맨 앞에서 읽고,
# 달리지 않은 틱 다음엔 #spR 을 전투 중 배율 #viewSprint 로 되돌린다)
scoreboard players set #spRk view 1
execute unless score #viewSprintAcc tmp matches 1.. run scoreboard players operation #spR view = #spM view
scoreboard players operation #spD view = #spM view
scoreboard players operation #spD view -= #spR view
execute if score #spD view > #viewSprintAcc tmp run scoreboard players operation #spD view = #viewSprintAcc tmp
scoreboard players operation #spN view = #viewSprintAcc tmp
scoreboard players operation #spN view *= #neg1 tmp
execute if score #spD view < #spN view run scoreboard players operation #spD view = #spN view
scoreboard players operation #spR view += #spD view
scoreboard players operation #sp view *= #spR view
scoreboard players operation #sp view /= #100 tmp
