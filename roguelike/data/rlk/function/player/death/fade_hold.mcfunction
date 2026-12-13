# @s = 플레이어: 지금 바로 다 검은 화면(#dthHold 틱 동안 붙듦). 사망 공간으로 가기 2틱 전과 가는 틱에 보낸다: 그 사이에 다른 것이 제목 줄을 지웠어도 검다
data modify storage rlk:death f.in set value 0
execute store result storage rlk:death f.stay int 1 run scoreboard players get #dthHold tmp
data modify storage rlk:death f.out set value 0
function rlk:player/death/fade with storage rlk:death f
