# 패턴의 끝을 퍼펙트로 막았다(@s = 라이덴의 몸, 빈틈의 첫 틱): 곁에 있으면 한 번 벤다
execute unless score #ph rdm matches 6 run return 0
execute if score #alSt rdm matches 1 run function rlk:boss/raiden/ally/dash_go
execute if score #alSt rdm matches 2 run function rlk:boss/raiden/ally/dash_go
execute if score #alSt rdm matches 3 run function rlk:boss/raiden/ally/dash_go
execute if score #alSt rdm matches 8 run function rlk:boss/raiden/ally/dash_go
