# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, 홍련일섬, the crimson field; locked 0-720, skippable 40-560 -> 566.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 720.
execute if score #sq hr matches 720.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..719 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/cs1/lock
function rlk:boss/scarlet/seq/cs1/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 6..27 run return run function rlk:boss/scarlet/seq/cs1/kb/6_27
execute if score #sq hr matches 30..500 run return run function rlk:boss/scarlet/seq/cs1/kb/30_500
execute if score #sq hr matches 601..612 run return run function rlk:boss/scarlet/seq/cs1/kb/601_612
execute if score #sq hr matches 613..624 run return run function rlk:boss/scarlet/seq/cs1/kb/613_624
execute if score #sq hr matches 625..636 run return run function rlk:boss/scarlet/seq/cs1/kb/625_636
execute if score #sq hr matches 637..648 run return run function rlk:boss/scarlet/seq/cs1/kb/637_648
execute if score #sq hr matches 649..660 run return run function rlk:boss/scarlet/seq/cs1/kb/649_660
execute if score #sq hr matches 661..720 run return run function rlk:boss/scarlet/seq/cs1/kb/661_720
