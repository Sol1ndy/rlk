# 누른 것(#wdCk tmp 5 → 1: 눌러진 틱부터)이 무엇인가 (@s = 플레이어; settings/room/act)
execute if score #wdHz tmp matches 1 run return run function rlk:settings/room/pick
execute if score #wdHz tmp matches 2 run return run function rlk:settings/room/back
execute if score #wdHz tmp matches 3 run return run function rlk:settings/room/go {d:-1}
execute if score #wdHz tmp matches 4 run return run function rlk:settings/room/go {d:1}
execute if score #wdHz tmp matches 5 if score #wdGap tmp matches ..2 if score #wdSl tmp matches 0 run return run function rlk:settings/room/grab
scoreboard players remove #wdCk tmp 1
