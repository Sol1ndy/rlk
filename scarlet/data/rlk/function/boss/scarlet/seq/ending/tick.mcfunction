# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/ending/skip
execute if score #sq_skd hr matches 0 if score #sq hr matches ..1382 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 10..71 run return run function rlk:boss/scarlet/seq/ending/kb/10_71
execute if score #sq hr matches 74..146 run return run function rlk:boss/scarlet/seq/ending/kb/74_146
execute if score #sq hr matches 148..204 run return run function rlk:boss/scarlet/seq/ending/kb/148_204
execute if score #sq hr matches 206..376 run return run function rlk:boss/scarlet/seq/ending/kb/206_376
execute if score #sq hr matches 378..446 run return run function rlk:boss/scarlet/seq/ending/kb/378_446
execute if score #sq hr matches 447..578 run return run function rlk:boss/scarlet/seq/ending/kb/447_578
execute if score #sq hr matches 592..1106 run return run function rlk:boss/scarlet/seq/ending/kb/592_1106
execute if score #sq hr matches 1118..1388 run return run function rlk:boss/scarlet/seq/ending/kb/1118_1388
