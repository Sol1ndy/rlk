# 이름을 눌렀다 (@s = 플레이어; settings/room/press): 가운데 스킨을 입고 나간다. 이미 입은 것이면 그대로 나간다
scoreboard players set #wdCk tmp 0
execute if score #wdN tmp = #skin opt run return run function rlk:settings/room/back
execute store result storage rlk:skin v.n int 1 run scoreboard players get #wdN tmp
function rlk:settings/skin/set with storage rlk:skin v
function rlk:settings/room/back
