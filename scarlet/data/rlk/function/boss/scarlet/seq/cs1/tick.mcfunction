# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, 홍련일섬, the crimson field; locked 0-720, skippable 40-560 -> 566.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 720.
execute if score #sq hr matches 720.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..719 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/cs1/lock
function rlk:boss/scarlet/seq/cs1/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 6..32 run return run function rlk:boss/scarlet/seq/cs1/kb/6_32
execute if score #sq hr matches 34..236 run return run function rlk:boss/scarlet/seq/cs1/kb/34_236
execute if score #sq hr matches 238..601 run return run function rlk:boss/scarlet/seq/cs1/kb/238_601
execute if score #sq hr matches 602..615 run return run function rlk:boss/scarlet/seq/cs1/kb/602_615
execute if score #sq hr matches 616..629 run return run function rlk:boss/scarlet/seq/cs1/kb/616_629
execute if score #sq hr matches 630..643 run return run function rlk:boss/scarlet/seq/cs1/kb/630_643
execute if score #sq hr matches 644..657 run return run function rlk:boss/scarlet/seq/cs1/kb/644_657
execute if score #sq hr matches 658..720 run return run function rlk:boss/scarlet/seq/cs1/kb/658_720
