# 가운데 스킨을 돌린다 (settings/room/act; 넘기는 동안은 쉰다). #wdYaw · #wdPch tmp = 쉬는 자세에서 돌아간 각도(1/100도; 좌우는 -18000 ~ 18000 으로 접는다),
# #wdVy · #wdVp = 한 틱에 도는 빠르기. 시선 1도 = 3.6도(시선 100도 = 한 바퀴)
execute if score #wdG tmp matches 1 if score #wdLen tmp matches 1.. run function rlk:settings/room/drag
# 놓은 뒤: 저절로 조금 더 돌다 멈춘다(틱마다 3/4, 0.2도 아래면 멈춤 — 나눗셈이 아래로 버려서 그대로 두면 -1 에서 끝나지 않는다)
execute unless score #wdG tmp matches 1 run function rlk:settings/room/coast
execute if score #wdG tmp matches 1 if score #wdLen tmp matches 0 run function rlk:settings/room/coast
execute if score #wdLen tmp matches ..98 run scoreboard players add #wdLen tmp 1
scoreboard players operation #wdYaw tmp += #wdDy tmp
execute if score #wdYaw tmp matches 18001.. run scoreboard players remove #wdYaw tmp 36000
execute if score #wdYaw tmp matches ..-18000 run scoreboard players add #wdYaw tmp 36000
# 위아래는 아래 85도 ~ 위 85도까지(쉬는 자세 6도에서 센 값)
scoreboard players operation #wdPch tmp += #wdDp tmp
execute if score #wdPch tmp matches 7901.. run scoreboard players set #wdPch tmp 7900
execute if score #wdPch tmp matches ..-9101 run scoreboard players set #wdPch tmp -9100
execute if score #wdYw tmp = #wdYaw tmp if score #wdPw tmp = #wdPch tmp run return 0
scoreboard players operation #wdYw tmp = #wdYaw tmp
scoreboard players operation #wdPw tmp = #wdPch tmp
# 표시에: 쉬는 자세(-24도 · 6도)를 더해 라디안으로
scoreboard players operation #wdT tmp = #wdYaw tmp
scoreboard players remove #wdT tmp 2400
execute store result storage rlk:skin v.y float 0.00017453293 run scoreboard players get #wdT tmp
scoreboard players operation #wdT tmp = #wdPch tmp
scoreboard players add #wdT tmp 600
execute store result storage rlk:skin v.p float 0.00017453293 run scoreboard players get #wdT tmp
function rlk:settings/room/turn_to with storage rlk:skin v
