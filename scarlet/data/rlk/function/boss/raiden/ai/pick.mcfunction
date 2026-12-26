# 다음 패턴을 고른다(#nx; @s = 몸, #d = 거리): 시험의 되풀이, 첫 차례, 그 뒤로는 무게
scoreboard players set #fs rdm 0
execute if score #mbLock mb matches 1.. run return run scoreboard players operation #nx rdm = #mbLock mb
execute if score #sq rdm matches ..8 run return run function rlk:boss/raiden/ai/first
function rlk:boss/raiden/ai/weigh
