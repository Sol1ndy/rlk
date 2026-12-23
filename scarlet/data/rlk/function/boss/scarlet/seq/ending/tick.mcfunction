# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 6..122 run return run function rlk:boss/scarlet/seq/ending/kb/6_122
execute if score #sq hr matches 123..263 run return run function rlk:boss/scarlet/seq/ending/kb/123_263
execute if score #sq hr matches 264..428 run return run function rlk:boss/scarlet/seq/ending/kb/264_428
execute if score #sq hr matches 429..453 run return run function rlk:boss/scarlet/seq/ending/kb/429_453
execute if score #sq hr matches 454..552 run return run function rlk:boss/scarlet/seq/ending/kb/454_552
execute if score #sq hr matches 628..834 run return run function rlk:boss/scarlet/seq/ending/kb/628_834
execute if score #sq hr matches 910..1112 run return run function rlk:boss/scarlet/seq/ending/kb/910_1112
execute if score #sq hr matches 1114..1388 run return run function rlk:boss/scarlet/seq/ending/kb/1114_1388
