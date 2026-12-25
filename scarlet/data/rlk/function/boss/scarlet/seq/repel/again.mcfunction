# repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-148, the bars on.
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..6 run return run function rlk:boss/scarlet/seq/repel/rb/1_6
execute if score #sq hr matches 7..26 run return run function rlk:boss/scarlet/seq/repel/rb/7_26
execute if score #sq hr matches 27..52 run return run function rlk:boss/scarlet/seq/repel/rb/27_52
execute if score #sq hr matches 53..66 run return run function rlk:boss/scarlet/seq/repel/rb/53_66
execute if score #sq hr matches 67..129 run return run function rlk:boss/scarlet/seq/repel/rb/67_129
execute if score #sq hr matches 130..147 run return run function rlk:boss/scarlet/seq/repel/rb/130_147
