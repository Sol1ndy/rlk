# 패턴 #tst 를 지금 시작한다(@s = 몸). 북의 마디면 그 북이 칠 차례여야 한다: 아니면 거기까지 찢어진 것으로 하고 셈을 처음으로
function rlk:boss/raiden/p2/halt
scoreboard players set #fs rdm 0
scoreboard players set #dc rdm -2
scoreboard players operation #t5 rdm = #tst rdm
scoreboard players remove #t5 rdm 11
execute if score #t5 rdm matches 0..4 unless score #t5 rdm = #dk rdm run function rlk:boss/raiden/test/drum
scoreboard players operation #nx rdm = #tst rdm
function rlk:boss/raiden/ai2/go
