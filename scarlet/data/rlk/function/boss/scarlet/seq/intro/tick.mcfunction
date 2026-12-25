# CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1440.
execute if score #sq hr matches 1440.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1439 run function rlk:boss/scarlet/seq/intro/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/intro/skip
execute if score #sq_skd hr matches 0 if score #sq hr matches ..1434 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 1..156 run return run function rlk:boss/scarlet/seq/intro/kb/1_156
execute if score #sq hr matches 158..344 run return run function rlk:boss/scarlet/seq/intro/kb/158_344
execute if score #sq hr matches 356..665 run return run function rlk:boss/scarlet/seq/intro/kb/356_665
execute if score #sq hr matches 672..970 run return run function rlk:boss/scarlet/seq/intro/kb/672_970
execute if score #sq hr matches 983..1150 run return run function rlk:boss/scarlet/seq/intro/kb/983_1150
execute if score #sq hr matches 1160..1267 run return run function rlk:boss/scarlet/seq/intro/kb/1160_1267
execute if score #sq hr matches 1268..1348 run return run function rlk:boss/scarlet/seq/intro/kb/1268_1348
execute if score #sq hr matches 1352..1440 run return run function rlk:boss/scarlet/seq/intro/kb/1352_1440
