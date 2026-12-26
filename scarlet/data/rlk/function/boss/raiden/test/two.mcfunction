# 2페이즈의 시험(@s = 몸, #tst = api2.TESTS2 와 PATTERNS2 의 번호). 1페이즈에서 부르면 장면 없이 넘어온다
execute if score #tst rdm matches 70 run return run function rlk:boss/raiden/test/scene
execute if score #tst rdm matches 71..75 run return run function rlk:boss/raiden/test/enter
execute if score #ph rdm matches 1 run function rlk:boss/raiden/test/first
execute unless score #ph rdm matches 4 run return 0
execute if score #tst rdm matches 79 run return run function rlk:boss/raiden/test/tear
execute if score #tst rdm matches 69 run return run function rlk:boss/raiden/test/reel
function rlk:boss/raiden/test/play
