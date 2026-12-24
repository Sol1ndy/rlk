# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 1..62 run return run function rlk:boss/scarlet/seq/ending/kb/1_62
execute if score #sq hr matches 63..134 run return run function rlk:boss/scarlet/seq/ending/kb/63_134
execute if score #sq hr matches 138..204 run return run function rlk:boss/scarlet/seq/ending/kb/138_204
execute if score #sq hr matches 206..320 run return run function rlk:boss/scarlet/seq/ending/kb/206_320
execute if score #sq hr matches 334..440 run return run function rlk:boss/scarlet/seq/ending/kb/334_440
execute if score #sq hr matches 441..464 run return run function rlk:boss/scarlet/seq/ending/kb/441_464
execute if score #sq hr matches 465..886 run return run function rlk:boss/scarlet/seq/ending/kb/465_886
execute if score #sq hr matches 898..1388 run return run function rlk:boss/scarlet/seq/ending/kb/898_1388
