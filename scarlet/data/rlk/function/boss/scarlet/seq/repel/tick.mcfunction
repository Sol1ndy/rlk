# repel {at:60|5} (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-140, the bars on.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 140.
execute if score #sq hr matches 140.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..139 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/repel/lock
execute if score #sq hr matches 4..13 run return run function rlk:boss/scarlet/seq/repel/kb/4_13
execute if score #sq hr matches 16..30 run return run function rlk:boss/scarlet/seq/repel/kb/16_30
execute if score #sq hr matches 36..53 run return run function rlk:boss/scarlet/seq/repel/kb/36_53
execute if score #sq hr matches 54..58 run return run function rlk:boss/scarlet/seq/repel/kb/54_58
execute if score #sq hr matches 59..63 run return run function rlk:boss/scarlet/seq/repel/kb/59_63
execute if score #sq hr matches 64..68 run return run function rlk:boss/scarlet/seq/repel/kb/64_68
execute if score #sq hr matches 69..101 run return run function rlk:boss/scarlet/seq/repel/kb/69_101
execute if score #sq hr matches 110..140 run return run function rlk:boss/scarlet/seq/repel/kb/110_140
