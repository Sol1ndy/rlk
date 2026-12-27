# 3페이즈의 시험(@s = 몸, #tst = api3.TESTS3 와 PATTERNS3 의 번호). 다른 페이즈에서 부르면 장면 없이 넘어온다. 갑주를 입는 장면과 마지막 한 칼 뒤에는 듣지 않는다
execute if score #ph rdm matches 3 run return 0
execute if score #ph rdm matches 9 run return 0
execute if score #ph rdm matches 11 run return 0
execute if score #tst rdm matches 80 run return run function rlk:boss/raiden/test/shed
execute if score #tst rdm matches 81 run return run function rlk:boss/raiden/test/third
execute unless score #ph rdm matches 6 run function rlk:boss/raiden/test/third
execute if score #tst rdm matches 83 run return run function rlk:boss/raiden/test/low
execute if score #tst rdm matches 84 run return run function rlk:boss/raiden/test/last
# 사라지는 박자의 판: #t5 = 이미 떨어진 손의 수
scoreboard players set #t5 rdm -1
execute if score #tst rdm matches 51 run scoreboard players set #t5 rdm 0
execute if score #tst rdm matches 52 run scoreboard players set #t5 rdm 1
execute if score #tst rdm matches 53 run scoreboard players set #t5 rdm 2
execute if score #tst rdm matches 54 run scoreboard players set #t5 rdm 3
execute if score #tst rdm matches 55 run scoreboard players set #t5 rdm 4
execute if score #tst rdm matches 85..86 run scoreboard players set #t5 rdm 4
execute if score #t5 rdm matches 0.. run return run function rlk:boss/raiden/fade/test
function rlk:boss/raiden/test/act
