# @s = 플레이어: '돌아가기'를 누름 — #dthOut 틱에 걸쳐 검게, 그 뒤 붙들어 둠(결과는 player/death/finish 가 그 아래에서)
execute store result storage rlk:death f.in int 1 run scoreboard players get #dthOut tmp
data modify storage rlk:death f.stay set value 40
data modify storage rlk:death f.out set value 0
function rlk:player/death/fade with storage rlk:death f
