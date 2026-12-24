# CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# 장면의 배우가 없는 틱 (@s = 보스의 몸; 잠금이 풀리면 mboss/cam/release 가 배우도 치운다): 이 틱의 자리와 모습으로 다시 세운다(p/<틱>). 이어지는
# char/cine/tick 이 이번 틱의 자세로 맞춘다.
execute if score #sq hr matches 1..651 run return run function rlk:boss/scarlet/seq/intro/p/1_651
execute if score #sq hr matches 652..689 run return run function rlk:boss/scarlet/seq/intro/p/652_689
execute if score #sq hr matches 690..1439 run return run function rlk:boss/scarlet/seq/intro/p/690_1439
