# repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-148, the bars on.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 148.
execute if score #sq hr matches 148.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..147 run function rlk:boss/scarlet/seq/repel/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/repel/skip
execute if score #sq_skd hr matches 0 if score #sq hr matches ..142 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 1..13 run return run function rlk:boss/scarlet/seq/repel/kb/1_13
execute if score #sq hr matches 16..30 run return run function rlk:boss/scarlet/seq/repel/kb/16_30
execute if score #sq hr matches 36..55 run return run function rlk:boss/scarlet/seq/repel/kb/36_55
execute if score #sq hr matches 56..62 run return run function rlk:boss/scarlet/seq/repel/kb/56_62
execute if score #sq hr matches 63..69 run return run function rlk:boss/scarlet/seq/repel/kb/63_69
execute if score #sq hr matches 70..113 run return run function rlk:boss/scarlet/seq/repel/kb/70_113
execute if score #sq hr matches 118..139 run return run function rlk:boss/scarlet/seq/repel/kb/118_139
execute if score #sq hr matches 140..148 run return run function rlk:boss/scarlet/seq/repel/kb/140_148
