# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-720.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 720.
execute if score #sq hr matches 720.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..719 run function rlk:boss/scarlet/seq/cs1/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/cs1/skip
execute if score #sq_skd hr matches 0 if score #sq hr matches ..714 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 1..28 run return run function rlk:boss/scarlet/seq/cs1/kb/1_28
execute if score #sq hr matches 30..179 run return run function rlk:boss/scarlet/seq/cs1/kb/30_179
execute if score #sq hr matches 180..275 run return run function rlk:boss/scarlet/seq/cs1/kb/180_275
execute if score #sq hr matches 276..464 run return run function rlk:boss/scarlet/seq/cs1/kb/276_464
execute if score #sq hr matches 478..640 run return run function rlk:boss/scarlet/seq/cs1/kb/478_640
execute if score #sq hr matches 644..658 run return run function rlk:boss/scarlet/seq/cs1/kb/644_658
execute if score #sq hr matches 659..668 run return run function rlk:boss/scarlet/seq/cs1/kb/659_668
execute if score #sq hr matches 684..720 run return run function rlk:boss/scarlet/seq/cs1/kb/684_720
