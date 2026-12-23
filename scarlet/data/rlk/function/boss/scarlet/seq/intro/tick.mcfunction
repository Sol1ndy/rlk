# CS0 intro (hr_design §3.1): 20 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1440.
execute if score #sq hr matches 1440.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1439 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/intro/lock
function rlk:boss/scarlet/seq/intro/skipin
execute if score #sq_skn hr matches 1 run return run scoreboard players set #sq_skn hr 0
execute if score #sq hr matches 24..129 run return run function rlk:boss/scarlet/seq/intro/kb/24_129
execute if score #sq hr matches 130..147 run return run function rlk:boss/scarlet/seq/intro/kb/130_147
execute if score #sq hr matches 148..165 run return run function rlk:boss/scarlet/seq/intro/kb/148_165
execute if score #sq hr matches 166..188 run return run function rlk:boss/scarlet/seq/intro/kb/166_188
execute if score #sq hr matches 189..359 run return run function rlk:boss/scarlet/seq/intro/kb/189_359
execute if score #sq hr matches 360..946 run return run function rlk:boss/scarlet/seq/intro/kb/360_946
execute if score #sq hr matches 980..1259 run return run function rlk:boss/scarlet/seq/intro/kb/980_1259
execute if score #sq hr matches 1290..1440 run return run function rlk:boss/scarlet/seq/intro/kb/1290_1440
