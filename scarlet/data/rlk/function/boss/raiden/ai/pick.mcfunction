# 다음 패턴을 고른다(#nx; @s = 몸, #d = 거리): 욕심의 대답, 시험의 되풀이, 멀면 끌고 달려오기, 첫 차례, 그 뒤로는 무게
scoreboard players set #fs rdm 0
execute if score #gq rdm matches 1 run return run function rlk:boss/raiden/ai/answer
execute if score #mbLock mb matches 1.. run return run scoreboard players operation #nx rdm = #mbLock mb
# 싸움의 첫 패턴은 멀어도 차례대로다: 달려가서 시작한다
execute if score #sq rdm matches ..0 run return run function rlk:boss/raiden/ai/first
execute if score #d rdm matches 801.. unless score #last rdm matches 7 run return run scoreboard players set #nx rdm 7
execute if score #sq rdm matches ..5 run return run function rlk:boss/raiden/ai/first
function rlk:boss/raiden/ai/weigh
