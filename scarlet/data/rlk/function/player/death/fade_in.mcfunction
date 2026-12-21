# @s = 플레이어: 돌아간 자리가 검은 화면에서 밝아진다 — 3틱 검게 둔 뒤(순간이동 직후의 화면) #dthIn 틱에 걸쳐 걷힘
data modify storage rlk:death f.in set value 0
data modify storage rlk:death f.stay set value 3
execute store result storage rlk:death f.out int 1 run scoreboard players get #dthIn tmp
function rlk:player/death/fade with storage rlk:death f
