# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..70 run return run function rlk:boss/scarlet/seq/ending/rb/1_70
execute if score #sq hr matches 71..94 run return run function rlk:boss/scarlet/seq/ending/rb/71_94
execute if score #sq hr matches 95..196 run return run function rlk:boss/scarlet/seq/ending/rb/95_196
execute if score #sq hr matches 197..240 run return run function rlk:boss/scarlet/seq/ending/rb/197_240
execute if score #sq hr matches 241..292 run return run function rlk:boss/scarlet/seq/ending/rb/241_292
execute if score #sq hr matches 293..420 run return run function rlk:boss/scarlet/seq/ending/rb/293_420
execute if score #sq hr matches 421..700 run return run function rlk:boss/scarlet/seq/ending/rb/421_700
execute if score #sq hr matches 701..1387 run return run function rlk:boss/scarlet/seq/ending/rb/701_1387
