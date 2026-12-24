# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; locked 0-720, skippable 40-560 -> 566.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 720.
execute if score #sq hr matches 720.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..719 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/cs1/lock
function rlk:boss/scarlet/seq/cs1/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 1..30 run return run function rlk:boss/scarlet/seq/cs1/kb/1_30
execute if score #sq hr matches 32..181 run return run function rlk:boss/scarlet/seq/cs1/kb/32_181
execute if score #sq hr matches 186..277 run return run function rlk:boss/scarlet/seq/cs1/kb/186_277
execute if score #sq hr matches 353..500 run return run function rlk:boss/scarlet/seq/cs1/kb/353_500
execute if score #sq hr matches 573..646 run return run function rlk:boss/scarlet/seq/cs1/kb/573_646
execute if score #sq hr matches 648..660 run return run function rlk:boss/scarlet/seq/cs1/kb/648_660
execute if score #sq hr matches 661..702 run return run function rlk:boss/scarlet/seq/cs1/kb/661_702
execute if score #sq hr matches 706..720 run return run function rlk:boss/scarlet/seq/cs1/kb/706_720
