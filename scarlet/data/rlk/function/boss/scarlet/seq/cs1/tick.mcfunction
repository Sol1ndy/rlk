# CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, 홍련일섬, the crimson field; locked 0-720, skippable 40-560 -> 566.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 720.
execute if score #sq hr matches 720.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..719 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/cs1/lock
function rlk:boss/scarlet/seq/cs1/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 6..27 run return run function rlk:boss/scarlet/seq/cs1/kb/6_27
execute if score #sq hr matches 30..464 run return run function rlk:boss/scarlet/seq/cs1/kb/30_464
execute if score #sq hr matches 478..609 run return run function rlk:boss/scarlet/seq/cs1/kb/478_609
execute if score #sq hr matches 610..621 run return run function rlk:boss/scarlet/seq/cs1/kb/610_621
execute if score #sq hr matches 622..633 run return run function rlk:boss/scarlet/seq/cs1/kb/622_633
execute if score #sq hr matches 634..645 run return run function rlk:boss/scarlet/seq/cs1/kb/634_645
execute if score #sq hr matches 646..657 run return run function rlk:boss/scarlet/seq/cs1/kb/646_657
execute if score #sq hr matches 658..720 run return run function rlk:boss/scarlet/seq/cs1/kb/658_720
