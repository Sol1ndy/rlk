# CS0 intro (hr_design §3.1): 20 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1440.
execute if score #sq hr matches 1440.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1439 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/intro/lock
function rlk:boss/scarlet/seq/intro/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 24..127 run return run function rlk:boss/scarlet/seq/intro/kb/24_127
execute if score #sq hr matches 128..143 run return run function rlk:boss/scarlet/seq/intro/kb/128_143
execute if score #sq hr matches 144..159 run return run function rlk:boss/scarlet/seq/intro/kb/144_159
execute if score #sq hr matches 160..180 run return run function rlk:boss/scarlet/seq/intro/kb/160_180
execute if score #sq hr matches 181..212 run return run function rlk:boss/scarlet/seq/intro/kb/181_212
execute if score #sq hr matches 213..712 run return run function rlk:boss/scarlet/seq/intro/kb/213_712
execute if score #sq hr matches 758..1236 run return run function rlk:boss/scarlet/seq/intro/kb/758_1236
execute if score #sq hr matches 1244..1440 run return run function rlk:boss/scarlet/seq/intro/kb/1244_1440
