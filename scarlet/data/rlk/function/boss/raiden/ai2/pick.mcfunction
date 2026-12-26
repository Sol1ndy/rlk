# 다음 패턴을 고른다(#nx; @s = 몸). #fs = 시작할 때 #fo 를 어떻게 하는가: 1 = 하나 나아간다, 2 = 같은 북 앞으로 되돌린다, 0 = 그대로(시험)
scoreboard players set #fs rdm 0
execute if score #mbLock mb matches 11..21 run return run scoreboard players operation #nx rdm = #mbLock mb
scoreboard players operation #t rdm = #fo rdm
scoreboard players operation #t rdm -= #dk rdm
scoreboard players operation #t rdm -= #dk rdm
execute if score #t rdm matches ..1 run return run function rlk:boss/raiden/ai2/next
scoreboard players set #fs rdm 2
function rlk:boss/raiden/ai2/weigh
