# repel {at:60|5} (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-140, the bars on.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 140.
execute if score #sq hr matches 140.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..139 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/repel/lock
execute if score #sq hr matches 1..13 run return run function rlk:boss/scarlet/seq/repel/kb/1_13
execute if score #sq hr matches 16..30 run return run function rlk:boss/scarlet/seq/repel/kb/16_30
execute if score #sq hr matches 36..55 run return run function rlk:boss/scarlet/seq/repel/kb/36_55
execute if score #sq hr matches 56..62 run return run function rlk:boss/scarlet/seq/repel/kb/56_62
execute if score #sq hr matches 63..69 run return run function rlk:boss/scarlet/seq/repel/kb/63_69
execute if score #sq hr matches 70..112 run return run function rlk:boss/scarlet/seq/repel/kb/70_112
execute if score #sq hr matches 113..137 run return run function rlk:boss/scarlet/seq/repel/kb/113_137
execute if score #sq hr matches 139..140 run return run function rlk:boss/scarlet/seq/repel/kb/139_140
