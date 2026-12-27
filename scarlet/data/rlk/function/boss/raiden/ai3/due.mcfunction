# 체력이 바닥에 닿은 뒤의 첫 빈 틱(@s = 몸): 35 % 의 오프닝의 검기, 10 % 의 사라지는 박자
execute if score #due rdm matches 2 run return run function rlk:boss/raiden/fade/start
scoreboard players set #fs rdm 0
scoreboard players set #nx rdm 44
function rlk:boss/raiden/ai3/start
