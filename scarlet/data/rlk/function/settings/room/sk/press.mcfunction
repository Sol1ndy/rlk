# 누른 것(#wdCk tmp 5 → 1: 눌러진 틱부터)이 무엇인가 (@s = 플레이어; settings/room/sk/act)
execute if score #wdHz tmp matches 2 run return run function rlk:settings/room/back
execute if score #wdHz tmp matches 3.. run return run function rlk:settings/room/sk/turn
scoreboard players remove #wdCk tmp 1
