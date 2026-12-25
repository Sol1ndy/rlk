# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, and the black over it; the hand-back under the black (api.END_TAIL; no coda in scarlet/).
# 장면의 배우가 없는 틱 (@s = 보스의 몸; 잠금이 풀리면 mboss/cam/release 가 배우도 치운다): 이 틱의 자리와 모습으로 다시 세운다(p/<틱>). 이어지는
# char/cine/tick 이 이번 틱의 자세로 맞춘다.
execute if score #sq hr matches 1..378 run return run function rlk:boss/scarlet/seq/ending/p/1_378
execute if score #sq hr matches 379..593 run return run function rlk:boss/scarlet/seq/ending/p/379_593
execute if score #sq hr matches 594..1451 run return run function rlk:boss/scarlet/seq/ending/p/594_1451
