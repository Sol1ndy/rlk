# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 6..100 run return run function rlk:boss/scarlet/seq/ending/kb/6_100
execute if score #sq hr matches 116..174 run return run function rlk:boss/scarlet/seq/ending/kb/116_174
execute if score #sq hr matches 176..286 run return run function rlk:boss/scarlet/seq/ending/kb/176_286
execute if score #sq hr matches 287..424 run return run function rlk:boss/scarlet/seq/ending/kb/287_424
execute if score #sq hr matches 425..442 run return run function rlk:boss/scarlet/seq/ending/kb/425_442
execute if score #sq hr matches 443..460 run return run function rlk:boss/scarlet/seq/ending/kb/443_460
execute if score #sq hr matches 461..910 run return run function rlk:boss/scarlet/seq/ending/kb/461_910
execute if score #sq hr matches 980..1388 run return run function rlk:boss/scarlet/seq/ending/kb/980_1388
