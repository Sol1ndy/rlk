# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, and the black over it; the hand-back under the black (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1452.
execute if score #sq hr matches 1452.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1451 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/ending/skip
execute if score #sq_skd hr matches 2 run function rlk:boss/scarlet/seq/lib/landed
execute if score #sq_skd hr matches 0 if score #sq hr matches ..1238 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 10..70 run return run function rlk:boss/scarlet/seq/ending/kb/10_70
execute if score #sq hr matches 71..142 run return run function rlk:boss/scarlet/seq/ending/kb/71_142
execute if score #sq hr matches 144..196 run return run function rlk:boss/scarlet/seq/ending/kb/144_196
execute if score #sq hr matches 198..311 run return run function rlk:boss/scarlet/seq/ending/kb/198_311
execute if score #sq hr matches 320..441 run return run function rlk:boss/scarlet/seq/ending/kb/320_441
execute if score #sq hr matches 442..467 run return run function rlk:boss/scarlet/seq/ending/kb/442_467
execute if score #sq hr matches 468..1116 run return run function rlk:boss/scarlet/seq/ending/kb/468_1116
execute if score #sq hr matches 1118..1452 run return run function rlk:boss/scarlet/seq/ending/kb/1118_1452
