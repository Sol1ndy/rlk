# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 6..119 run return run function rlk:boss/scarlet/seq/ending/kb/6_119
execute if score #sq hr matches 120..192 run return run function rlk:boss/scarlet/seq/ending/kb/120_192
execute if score #sq hr matches 228..349 run return run function rlk:boss/scarlet/seq/ending/kb/228_349
execute if score #sq hr matches 350..445 run return run function rlk:boss/scarlet/seq/ending/kb/350_445
execute if score #sq hr matches 446..678 run return run function rlk:boss/scarlet/seq/ending/kb/446_678
execute if score #sq hr matches 679..924 run return run function rlk:boss/scarlet/seq/ending/kb/679_924
execute if score #sq hr matches 926..1122 run return run function rlk:boss/scarlet/seq/ending/kb/926_1122
execute if score #sq hr matches 1124..1388 run return run function rlk:boss/scarlet/seq/ending/kb/1124_1388
