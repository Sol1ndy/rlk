# last, the counter at 5 % (hr_design §3.4b): the shadow, the eight, the lotus; he has her scabbard, her thrust ends in it, the one cut, he throws her the sword; the bar empty at 97; locked 0-140, the bars on; the ending follows on the same stage.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 140.
execute if score #sq hr matches 140.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..140 run function rlk:boss/scarlet/seq/last/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/last/skip
execute if score #sq_skd hr matches 0 if score #sq hr matches ..134 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 2..18 run return run function rlk:boss/scarlet/seq/last/kb/2_18
execute if score #sq hr matches 19..35 run return run function rlk:boss/scarlet/seq/last/kb/19_35
execute if score #sq hr matches 36..56 run return run function rlk:boss/scarlet/seq/last/kb/36_56
execute if score #sq hr matches 57..72 run return run function rlk:boss/scarlet/seq/last/kb/57_72
execute if score #sq hr matches 73..88 run return run function rlk:boss/scarlet/seq/last/kb/73_88
execute if score #sq hr matches 92..108 run return run function rlk:boss/scarlet/seq/last/kb/92_108
execute if score #sq hr matches 109..121 run return run function rlk:boss/scarlet/seq/last/kb/109_121
execute if score #sq hr matches 122..140 run return run function rlk:boss/scarlet/seq/last/kb/122_140
