# last, the counter at 5 % (hr_design §3.4b): the shadow, the eight, the lotus; he has her scabbard, her thrust ends in it, the one cut, he throws her the sword; the bar empty at 97; locked 0-140, the bars on; the ending follows on the same stage.
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..13 run return run function rlk:boss/scarlet/seq/last/rb/1_13
execute if score #sq hr matches 14..37 run return run function rlk:boss/scarlet/seq/last/rb/14_37
execute if score #sq hr matches 38..72 run return run function rlk:boss/scarlet/seq/last/rb/38_72
execute if score #sq hr matches 73..85 run return run function rlk:boss/scarlet/seq/last/rb/73_85
execute if score #sq hr matches 86..103 run return run function rlk:boss/scarlet/seq/last/rb/86_103
execute if score #sq hr matches 104..140 run return run function rlk:boss/scarlet/seq/last/rb/104_140
