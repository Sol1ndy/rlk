# 지금 북을 찢는다(@s = 몸). 고리가 도는 동안에는 걸려 있는 북이 없다
execute if score #dst rdm matches 5 run return 0
scoreboard players add #chf rdm 1000
function rlk:boss/raiden/drum/chips
