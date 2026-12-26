# 같은 자리의 다음 수업 (@s = 플레이어, at @s; flow/ls/start · done)
execute if score #lsN fl matches 2 run return run function rlk:flow/ls/start {n:3}
execute if score #lsN fl matches 4 run return run function rlk:flow/ls/start {n:5}
execute if score #lsN fl matches 6 run return run function rlk:flow/ls/start {n:7}
execute if score #lsN fl matches 8 run return run function rlk:flow/ls/start {n:9}
scoreboard players set #lsN fl 0
