# The intro skip input (@s = body, every tick of the sequence; hr_design §3.0): from 20 to 1270 the jump key
# (rlk:in_jump; round V: Shift is no input) counts while it is held, a release resets the count;
# 20 t held -> the skip (seq/intro/skip, then #sq = 1289: the next tick is 1290).
# Parked while a sequence of seq.py runs (seq/intro/skipin holds #skip at -1 and reads the key itself): this input
# only serves a stand-in sequence.
execute if score #skip hr matches ..-1 run return 0
execute if score #skp hr matches 1.. if score #sq hr = #skp hr run return run function rlk:boss/scarlet/core/skip_go
execute if score #sq hr matches 1271.. run return run function rlk:boss/scarlet/core/skip_clear
execute unless score #sq hr matches 20..1270 run return 0
execute as @a[tag=player,limit=1] if predicate rlk:in_jump run scoreboard players add #skip hr 1
execute as @a[tag=player,limit=1] unless predicate rlk:in_jump run scoreboard players set #skip hr 0
execute if score #skip hr matches 20.. run return run function rlk:boss/scarlet/core/skip_go
