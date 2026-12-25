# CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..320 run return run function rlk:boss/scarlet/seq/intro/rb/1_320
execute if score #sq hr matches 321..536 run return run function rlk:boss/scarlet/seq/intro/rb/321_536
execute if score #sq hr matches 537..821 run return run function rlk:boss/scarlet/seq/intro/rb/537_821
execute if score #sq hr matches 822..1040 run return run function rlk:boss/scarlet/seq/intro/rb/822_1040
execute if score #sq hr matches 1041..1259 run return run function rlk:boss/scarlet/seq/intro/rb/1041_1259
execute if score #sq hr matches 1260..1387 run return run function rlk:boss/scarlet/seq/intro/rb/1260_1387
execute if score #sq hr matches 1388..1438 run return run function rlk:boss/scarlet/seq/intro/rb/1388_1438
execute if score #sq hr matches 1439 run return run function rlk:boss/scarlet/seq/intro/r/1439
