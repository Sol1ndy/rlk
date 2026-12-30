# 다음 패턴을 고른다(#nx; @s = 몸): 시험의 되풀이, 첫 차례(봉인이 풀린 뒤에는 그 처음 둘), 그 뒤로는 무게
scoreboard players set #fs rdm 0
execute if score #mbLock mb matches 31..36 run return run scoreboard players operation #nx rdm = #mbLock mb
execute if score #mbLock mb matches 41..43 run return run scoreboard players operation #nx rdm = #mbLock mb
execute if score #mbLock mb matches 45..49 run return run scoreboard players operation #nx rdm = #mbLock mb
execute if score #mbLock mb matches 56 run return run scoreboard players operation #nx rdm = #mbLock mb
execute if score #sq rdm matches ..4 run return run function rlk:boss/raiden/ai3/first
execute if score #sq rdm matches 10..11 run return run function rlk:boss/raiden/ai3/after
function rlk:boss/raiden/ai3/weigh
