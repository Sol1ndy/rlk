# CS0 intro (hr_design §3.1): 20 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1440.
execute if score #sq hr matches 1440.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1439 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/intro/lock
function rlk:boss/scarlet/seq/intro/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 24..139 run return run function rlk:boss/scarlet/seq/intro/kb/24_139
execute if score #sq hr matches 140..167 run return run function rlk:boss/scarlet/seq/intro/kb/140_167
execute if score #sq hr matches 168..216 run return run function rlk:boss/scarlet/seq/intro/kb/168_216
execute if score #sq hr matches 217..522 run return run function rlk:boss/scarlet/seq/intro/kb/217_522
execute if score #sq hr matches 530..766 run return run function rlk:boss/scarlet/seq/intro/kb/530_766
execute if score #sq hr matches 770..990 run return run function rlk:boss/scarlet/seq/intro/kb/770_990
execute if score #sq hr matches 1024..1236 run return run function rlk:boss/scarlet/seq/intro/kb/1024_1236
execute if score #sq hr matches 1244..1440 run return run function rlk:boss/scarlet/seq/intro/kb/1244_1440
