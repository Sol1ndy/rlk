# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).
# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와
# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.
title @a[tag=player] actionbar ""
execute as @a[tag=player,limit=1] run function rlk:view/post/clear
execute if score #sq hr matches 1..74 run return run function rlk:boss/scarlet/seq/ending/rb/1_74
execute if score #sq hr matches 75..132 run return run function rlk:boss/scarlet/seq/ending/rb/75_132
execute if score #sq hr matches 133..216 run return run function rlk:boss/scarlet/seq/ending/rb/133_216
execute if score #sq hr matches 217..274 run return run function rlk:boss/scarlet/seq/ending/rb/217_274
execute if score #sq hr matches 275..378 run return run function rlk:boss/scarlet/seq/ending/rb/275_378
execute if score #sq hr matches 379..700 run return run function rlk:boss/scarlet/seq/ending/rb/379_700
execute if score #sq hr matches 701..1373 run return run function rlk:boss/scarlet/seq/ending/rb/701_1373
execute if score #sq hr matches 1374..1387 run return run function rlk:boss/scarlet/seq/ending/r/1374_1387
