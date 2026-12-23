# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 6..96 run return run function rlk:boss/scarlet/seq/ending/kb/6_96
execute if score #sq hr matches 100..162 run return run function rlk:boss/scarlet/seq/ending/kb/100_162
execute if score #sq hr matches 174..264 run return run function rlk:boss/scarlet/seq/ending/kb/174_264
execute if score #sq hr matches 266..420 run return run function rlk:boss/scarlet/seq/ending/kb/266_420
execute if score #sq hr matches 422..438 run return run function rlk:boss/scarlet/seq/ending/kb/422_438
execute if score #sq hr matches 439..455 run return run function rlk:boss/scarlet/seq/ending/kb/439_455
execute if score #sq hr matches 456..677 run return run function rlk:boss/scarlet/seq/ending/kb/456_677
execute if score #sq hr matches 678..1388 run return run function rlk:boss/scarlet/seq/ending/kb/678_1388
