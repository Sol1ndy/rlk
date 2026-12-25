# CS0 intro (hr_design §3.1): 16 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: line 11, the draw, the stance.
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1930.
execute if score #sq hr matches 1930.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1929 run function rlk:boss/scarlet/seq/intro/lock
execute if score #sq_skd hr matches 1 run return run function rlk:boss/scarlet/seq/intro/skip
execute if score #sq_skd hr matches 2 run function rlk:boss/scarlet/seq/lib/landed
execute if score #sq_skd hr matches 0 if score #sq hr matches ..1738 if function rlk:boss/scarlet/seq/lib/skipin run return run function rlk:boss/scarlet/seq/lib/skipgo
execute if score #sq hr matches 1..271 run return run function rlk:boss/scarlet/seq/intro/kb/1_271
execute if score #sq hr matches 274..409 run return run function rlk:boss/scarlet/seq/intro/kb/274_409
execute if score #sq hr matches 412..785 run return run function rlk:boss/scarlet/seq/intro/kb/412_785
execute if score #sq hr matches 786..1178 run return run function rlk:boss/scarlet/seq/intro/kb/786_1178
execute if score #sq hr matches 1179..1510 run return run function rlk:boss/scarlet/seq/intro/kb/1179_1510
execute if score #sq hr matches 1512..1719 run return run function rlk:boss/scarlet/seq/intro/kb/1512_1719
execute if score #sq hr matches 1720..1809 run return run function rlk:boss/scarlet/seq/intro/kb/1720_1809
execute if score #sq hr matches 1811..1930 run return run function rlk:boss/scarlet/seq/intro/kb/1811_1930
