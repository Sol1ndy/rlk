# The cs1 skip input (@s = the body, every tick of the sequence; v_brief VC 5): from 40 to 560 the jump key
# (rlk:in_jump) counts while it is held, a release resets the count; 20 t held -> the skip (skipgo:
# seq/cs1/skip, then #sq = 565: the next tick is 566). Nothing on the screen says so (api.SKIP_TEXT is empty).
# The core's Shift input (core/skip) rests while #skip is -1.
scoreboard players set #skip hr -1
execute if score #sq_skd hr matches 1 run return 0
execute if score #skp hr matches 1.. if score #sq hr = #skp hr run return run function rlk:boss/scarlet/seq/cs1/skipgo
execute if score #sq hr matches 561.. run return run function rlk:boss/scarlet/seq/cs1/skipoff
execute unless score #sq hr matches 40..560 run return 0
execute as @a[tag=player,limit=1] if predicate rlk:in_jump run scoreboard players add #sq_sk hr 1
execute as @a[tag=player,limit=1] unless predicate rlk:in_jump run scoreboard players set #sq_sk hr 0
execute if score #sq_sk hr matches 20.. run return run function rlk:boss/scarlet/seq/cs1/skipgo
