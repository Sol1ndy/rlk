# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 6..120 run return run function rlk:boss/scarlet/seq/ending/kb/6_120
execute if score #sq hr matches 121..264 run return run function rlk:boss/scarlet/seq/ending/kb/121_264
execute if score #sq hr matches 266..426 run return run function rlk:boss/scarlet/seq/ending/kb/266_426
execute if score #sq hr matches 428..478 run return run function rlk:boss/scarlet/seq/ending/kb/428_478
execute if score #sq hr matches 486..699 run return run function rlk:boss/scarlet/seq/ending/kb/486_699
execute if score #sq hr matches 716..922 run return run function rlk:boss/scarlet/seq/ending/kb/716_922
execute if score #sq hr matches 924..1116 run return run function rlk:boss/scarlet/seq/ending/kb/924_1116
execute if score #sq hr matches 1118..1388 run return run function rlk:boss/scarlet/seq/ending/kb/1118_1388
