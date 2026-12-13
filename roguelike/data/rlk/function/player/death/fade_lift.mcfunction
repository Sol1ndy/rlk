# @s = 플레이어: 검은 화면이 걷힌다(#dthLiftN 틱). 떠 있는 제목의 시간만 바꾼다 — Hud.setTimes 는 제목이 떠 있으면 남은 시간을 in+stay+out 으로
# 다시 잡으므로(0 + 0 + N) 그 틱부터 N 틱에 걸쳐 255 → 0. 제목이 떠 있지 않으면(이미 지워짐) 아무것도 보이지 않는다
execute store result storage rlk:death f.out int 1 run scoreboard players get #dthLiftN tmp
function rlk:player/death/fade_lift2 with storage rlk:death f
