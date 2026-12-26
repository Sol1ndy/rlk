# 왼쪽이나 오른쪽으로 돌기 시작한다(@s = 몸)
execute store result score #t rdm run random value 0..1
execute if score #t rdm matches 0 run return run function rlk:boss/raiden/ai/m/2
function rlk:boss/raiden/ai/m/3
