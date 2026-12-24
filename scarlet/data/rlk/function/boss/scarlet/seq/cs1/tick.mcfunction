# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-720, skippable 40-560 -> 566.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 720.
execute if score #sq hr matches 720.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..719 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/cs1/lock
function rlk:boss/scarlet/seq/cs1/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 1..28 run return run function rlk:boss/scarlet/seq/cs1/kb/1_28
execute if score #sq hr matches 30..179 run return run function rlk:boss/scarlet/seq/cs1/kb/30_179
execute if score #sq hr matches 180..238 run return run function rlk:boss/scarlet/seq/cs1/kb/180_238
execute if score #sq hr matches 275..581 run return run function rlk:boss/scarlet/seq/cs1/kb/275_581
execute if score #sq hr matches 586..648 run return run function rlk:boss/scarlet/seq/cs1/kb/586_648
execute if score #sq hr matches 649..660 run return run function rlk:boss/scarlet/seq/cs1/kb/649_660
execute if score #sq hr matches 661..684 run return run function rlk:boss/scarlet/seq/cs1/kb/661_684
execute if score #sq hr matches 698..720 run return run function rlk:boss/scarlet/seq/cs1/kb/698_720
