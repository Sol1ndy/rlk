# 자리가 바뀌었다 (@s = 플레이어, at @s; flow/ls/tick): 그 자리의 첫 수업
function rlk:flow/ls/drop
scoreboard players operation #lsP fl = #lsQ fl
execute if score #lsP fl matches 0 if score #flSt fl matches 1 run function rlk:flow/ls/start {n:1}
execute if score #lsP fl matches 1 run function rlk:flow/ls/start {n:2}
execute if score #lsP fl matches 2 run function rlk:flow/ls/start {n:4}
execute if score #lsP fl matches 3 run function rlk:flow/ls/start {n:6}
execute if score #lsP fl matches 4 run function rlk:flow/ls/start {n:8}
