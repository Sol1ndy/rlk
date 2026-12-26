# @s = 플레이어: 돌아간 자리가 검은 화면에서 밝아진다 — 15틱 검게 둔 뒤(멀리 옮긴 자리의 땅이 클라이언트에 닿고 그려질 때까지) #dthIn 틱에 걸쳐 걷힘
data modify storage rlk:death f.in set value 0
data modify storage rlk:death f.stay set value 15
execute store result storage rlk:death f.out int 1 run scoreboard players get #dthIn tmp
function rlk:player/death/fade with storage rlk:death f
