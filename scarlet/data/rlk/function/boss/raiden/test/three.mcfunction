# 3페이즈의 시험(@s = 몸, #tst = api3.TESTS3 와 PATTERNS3 의 번호). 다른 페이즈에서 부르면 장면 없이 넘어온다. 장면이 도는 동안에는 듣지 않는다
execute if score #ph rdm matches 3 run return 0
execute if score #ph rdm matches 8 run return 0
execute if score #ph rdm matches 9 run return 0
execute if score #ph rdm matches 11 run return 0
execute if score #tst rdm matches 80 run return run function rlk:boss/raiden/test/shed
execute if score #tst rdm matches 81 run return run function rlk:boss/raiden/test/third
execute unless score #ph rdm matches 6 run function rlk:boss/raiden/test/third
execute if score #tst rdm matches 83 run return run function rlk:boss/raiden/test/low
execute if score #tst rdm matches 84 run return run function rlk:boss/raiden/test/last
execute if score #tst rdm matches 85 run return run function rlk:boss/raiden/test/ally
execute if score #tst rdm matches 44 run return run function rlk:boss/raiden/test/seal
execute if score #tst rdm matches 51 run scoreboard players set #lap rdm 1
execute if score #tst rdm matches 52 run scoreboard players set #lap rdm 2
execute if score #tst rdm matches 53 run scoreboard players set #lap rdm 3
execute if score #tst rdm matches 51..53 run return run function rlk:boss/raiden/test/clock
execute if score #tst rdm matches 86 run scoreboard players set #lap rdm 0
execute if score #tst rdm matches 86 run return run function rlk:boss/raiden/test/clock
# 등을 맞대고 하는 패턴에는 홍련이 있어야 한다
execute if score #tst rdm matches 56 if score #sld rdm matches 0 run function rlk:boss/raiden/test/ally
function rlk:boss/raiden/test/act
