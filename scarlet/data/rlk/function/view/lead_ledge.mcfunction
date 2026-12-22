# view/lead: 발 높이의 소수부(#lf view)가 0.4 이상일 때, 다음 정수 높이에서 다시 (@s = 플레이어; 바닐라의 오르는 높이 0.6 안)
execute store result score #lq view run data get storage rlk:pos q[1] 10000
scoreboard players operation #lq view -= #lf view
scoreboard players add #lq view 10000
execute store result storage rlk:pos q[1] double 0.0001 run scoreboard players get #lq view
function rlk:view/lead_put
