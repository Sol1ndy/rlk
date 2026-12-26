# 끊겼다(@s = 몸, p2/pause · reload): 친 타의 결과를 아직 읽지 않았으면 지금 센다. 결과는 타격 다음 틱에 읽는데 퍼펙트의 멈춤 동안 끊기면 그 틱이 오지 않는다
execute if score #pat rdm matches 11 run return run function rlk:boss/raiden/drum/due/drum1
execute if score #pat rdm matches 12 run return run function rlk:boss/raiden/drum/due/drum2
execute if score #pat rdm matches 13 run return run function rlk:boss/raiden/drum/due/drum3
execute if score #pat rdm matches 14 run return run function rlk:boss/raiden/drum/due/drum4
execute if score #pat rdm matches 15 run return run function rlk:boss/raiden/drum/due/drum5
