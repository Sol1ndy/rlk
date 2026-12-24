# CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1440.
execute if score #sq hr matches 1440.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1439 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/intro/lock
function rlk:boss/scarlet/seq/intro/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 1..153 run return run function rlk:boss/scarlet/seq/intro/kb/1_153
execute if score #sq hr matches 156..332 run return run function rlk:boss/scarlet/seq/intro/kb/156_332
execute if score #sq hr matches 340..652 run return run function rlk:boss/scarlet/seq/intro/kb/340_652
execute if score #sq hr matches 658..928 run return run function rlk:boss/scarlet/seq/intro/kb/658_928
execute if score #sq hr matches 938..1124 run return run function rlk:boss/scarlet/seq/intro/kb/938_1124
execute if score #sq hr matches 1130..1259 run return run function rlk:boss/scarlet/seq/intro/kb/1130_1259
execute if score #sq hr matches 1261..1333 run return run function rlk:boss/scarlet/seq/intro/kb/1261_1333
execute if score #sq hr matches 1335..1440 run return run function rlk:boss/scarlet/seq/intro/kb/1335_1440
