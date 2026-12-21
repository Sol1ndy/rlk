# 사망 연출의 시간표를 load 의 상수에서 계산 (player/death/start). 모두 체력이 0 이 된 틱에서 센 틱
# #dthF0 어두워지기 시작: 레인 DM 이 내놓은 '고개가 다 떨어진 틱'(#dmHead tmp)이 있으면 그보다 #dthFadeBf 틱 앞, 없으면 #dthFade
scoreboard players operation #dthF0 tmp = #dthFade tmp
execute if score #dmHead tmp matches 1.. run scoreboard players operation #dthF0 tmp = #dmHead tmp
execute if score #dmHead tmp matches 1.. run scoreboard players operation #dthF0 tmp -= #dthFadeBf tmp
execute if score #dthF0 tmp matches ..0 run scoreboard players set #dthF0 tmp 1
# #dthBk 화면이 다 검어야 하는 틱 = 사망 공간으로 가기 2틱 전(그 틱과 가는 틱에 검은 화면을 다시 보낸다), #dthFN 어두워지는 길이(그 안에 끝나게 줄인다)
scoreboard players operation #dthBk tmp = #dthRoom tmp
scoreboard players remove #dthBk tmp 2
scoreboard players operation #dthFN tmp = #dthBk tmp
scoreboard players operation #dthFN tmp -= #dthF0 tmp
execute if score #dthFN tmp > #dthFadeN tmp run scoreboard players operation #dthFN tmp = #dthFadeN tmp
execute if score #dthFN tmp matches ..0 run scoreboard players set #dthFN tmp 0
# #dthLiftE 검은 화면이 다 걷힌 틱, #dthHold 사망 공간에 온 틱부터 걷히기 시작할 때까지 검은 화면을 붙들 틱 수(여유 20)
scoreboard players operation #dthLiftE tmp = #dthLift tmp
scoreboard players operation #dthLiftE tmp += #dthLiftN tmp
scoreboard players operation #dthHold tmp = #dthLift tmp
scoreboard players operation #dthHold tmp -= #dthRoom tmp
scoreboard players add #dthHold tmp 20
execute if score #dthHold tmp matches ..20 run scoreboard players set #dthHold tmp 20
# #dthFinT 돌아가기: 누른 틱부터 #dthOut 틱 동안 어두워지고 #dthOutH 틱 뒤에 결과
scoreboard players operation #dthFinT tmp = #dthOut tmp
scoreboard players operation #dthFinT tmp += #dthOutH tmp
