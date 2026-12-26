# 문 앞의 키 그림을 거둔다 (실행자 없음; flow/door/wait · enter · flow/op/cut)
scoreboard players set #gtA fl 0
execute unless score #gtN fl matches 1 run return 0
scoreboard players set #gtN fl 0
function rlk:view/talk/end
