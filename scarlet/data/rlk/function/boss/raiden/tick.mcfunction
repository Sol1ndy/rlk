# 싸움의 한 틱(@s = 몸): 모듈이 먼저, 리그가 뒤에 돈다
execute if score #ph rdm matches 0 run function rlk:boss/raiden/core/intro/done
execute if score #ph rdm matches 1 run function rlk:boss/raiden/core/fight
execute if score #ph rdm matches 2 run function rlk:boss/raiden/core/yield/tick
function rlk:boss/raiden/rig/tick
