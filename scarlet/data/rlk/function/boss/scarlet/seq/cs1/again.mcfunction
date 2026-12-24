# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-720, skippable 40-560 -> 566.
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..9 run return run function rlk:boss/scarlet/seq/cs1/rb/1_9
execute if score #sq hr matches 10..34 run return run function rlk:boss/scarlet/seq/cs1/rb/10_34
execute if score #sq hr matches 35..110 run return run function rlk:boss/scarlet/seq/cs1/rb/35_110
execute if score #sq hr matches 111..380 run return run function rlk:boss/scarlet/seq/cs1/rb/111_380
execute if score #sq hr matches 381..412 run return run function rlk:boss/scarlet/seq/cs1/rb/381_412
execute if score #sq hr matches 413..500 run return run function rlk:boss/scarlet/seq/cs1/rb/413_500
execute if score #sq hr matches 501..650 run return run function rlk:boss/scarlet/seq/cs1/rb/501_650
execute if score #sq hr matches 651..719 run return run function rlk:boss/scarlet/seq/cs1/rb/651_719
