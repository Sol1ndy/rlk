# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, and the black over it; the hand-back under the black (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/ending/skip
execute if score #sq_skd hr matches 0 if score #sq hr matches ..1382 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 10..63 run return run function rlk:boss/scarlet/seq/ending/kb/10_63
execute if score #sq hr matches 70..134 run return run function rlk:boss/scarlet/seq/ending/kb/70_134
execute if score #sq hr matches 138..190 run return run function rlk:boss/scarlet/seq/ending/kb/138_190
execute if score #sq hr matches 191..302 run return run function rlk:boss/scarlet/seq/ending/kb/191_302
execute if score #sq hr matches 304..436 run return run function rlk:boss/scarlet/seq/ending/kb/304_436
execute if score #sq hr matches 437..461 run return run function rlk:boss/scarlet/seq/ending/kb/437_461
execute if score #sq hr matches 462..882 run return run function rlk:boss/scarlet/seq/ending/kb/462_882
execute if score #sq hr matches 884..1388 run return run function rlk:boss/scarlet/seq/ending/kb/884_1388
