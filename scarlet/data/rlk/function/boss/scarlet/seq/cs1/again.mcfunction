# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-755.
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..10 run return run function rlk:boss/scarlet/seq/cs1/rb/1_10
execute if score #sq hr matches 11..84 run return run function rlk:boss/scarlet/seq/cs1/rb/11_84
execute if score #sq hr matches 85..311 run return run function rlk:boss/scarlet/seq/cs1/rb/85_311
execute if score #sq hr matches 312..447 run return run function rlk:boss/scarlet/seq/cs1/rb/312_447
execute if score #sq hr matches 448..639 run return run function rlk:boss/scarlet/seq/cs1/rb/448_639
execute if score #sq hr matches 640..737 run return run function rlk:boss/scarlet/seq/cs1/rb/640_737
execute if score #sq hr matches 738..754 run return run function rlk:boss/scarlet/seq/cs1/r/738_754
