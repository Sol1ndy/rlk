# 다음 패턴을 고른다(#nx; @s = 몸): 시험의 되풀이, 다시 오는 오프닝의 검기, 35 % 아래의 첫 패턴인 별, 첫 차례, 그 뒤로는 무게
scoreboard players set #fs rdm 0
execute if score #mbLock mb matches 31..47 run return run scoreboard players operation #nx rdm = #mbLock mb
execute if score #fvn rdm matches 1..2 if score #fvo rdm matches 0 if score #fvw rdm matches ..0 run return run scoreboard players set #nx rdm 44
execute if score #fvn rdm matches 1.. if score #sq rdm matches ..10 run return run function rlk:boss/raiden/ai3/star
execute if score #sq rdm matches ..4 run return run function rlk:boss/raiden/ai3/first
function rlk:boss/raiden/ai3/weigh
