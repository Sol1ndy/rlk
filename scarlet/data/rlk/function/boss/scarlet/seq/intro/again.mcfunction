# CS0 intro (hr_design §3.1): 16 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..240 run return run function rlk:boss/scarlet/seq/intro/rb/1_240
execute if score #sq hr matches 241..705 run return run function rlk:boss/scarlet/seq/intro/rb/241_705
execute if score #sq hr matches 706..994 run return run function rlk:boss/scarlet/seq/intro/rb/706_994
execute if score #sq hr matches 995..1355 run return run function rlk:boss/scarlet/seq/intro/rb/995_1355
execute if score #sq hr matches 1356..1721 run return run function rlk:boss/scarlet/seq/intro/rb/1356_1721
execute if score #sq hr matches 1722..1758 run return run function rlk:boss/scarlet/seq/intro/rb/1722_1758
execute if score #sq hr matches 1759..1870 run return run function rlk:boss/scarlet/seq/intro/rb/1759_1870
execute if score #sq hr matches 1871..1929 run return run function rlk:boss/scarlet/seq/intro/rb/1871_1929
