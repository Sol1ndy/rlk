# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-755.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 755.
execute if score #sq hr matches 755.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..754 run function rlk:boss/scarlet/seq/cs1/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/cs1/skip
execute if score #sq_skd hr matches 2 run function rlk:boss/scarlet/seq/lib/landed
execute if score #sq_skd hr matches 0 if score #sq hr matches ..581 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 1..28 run return run function rlk:boss/scarlet/seq/cs1/kb/1_28
execute if score #sq hr matches 30..179 run return run function rlk:boss/scarlet/seq/cs1/kb/30_179
execute if score #sq hr matches 180..267 run return run function rlk:boss/scarlet/seq/cs1/kb/180_267
execute if score #sq hr matches 273..453 run return run function rlk:boss/scarlet/seq/cs1/kb/273_453
execute if score #sq hr matches 459..661 run return run function rlk:boss/scarlet/seq/cs1/kb/459_661
execute if score #sq hr matches 669..691 run return run function rlk:boss/scarlet/seq/cs1/kb/669_691
execute if score #sq hr matches 692..701 run return run function rlk:boss/scarlet/seq/cs1/kb/692_701
execute if score #sq hr matches 702..755 run return run function rlk:boss/scarlet/seq/cs1/kb/702_755
