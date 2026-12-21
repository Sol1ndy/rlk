# @s = 플레이어: 어두워지기 시작(#dthFN 틱에 걸쳐 검게, 그 뒤 붙들어 둠 — 사망 공간으로 가기 전에 fade_hold 가 다시 보낸다)
execute store result storage rlk:death f.in int 1 run scoreboard players get #dthFN tmp
data modify storage rlk:death f.stay set value 60
data modify storage rlk:death f.out set value 0
function rlk:player/death/fade with storage rlk:death f
