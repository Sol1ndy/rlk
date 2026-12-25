# Hook death_tick (@s = body, #mbT 1.. until cur.death = H + 36): the ending on #sq with its tail
# (the held H pose, the black over it, the player's own view and the hand-back under the black at H + 34); the framework's death
# finish follows (scarlet/: no coda).
scoreboard players add #sq hr 1
execute if score #sqn hr matches 7 run function rlk:boss/scarlet/seq/ending/tick
execute if score #sq_sig hr matches 1.. run scoreboard players set #sq_sig hr 0
function rlk:boss/scarlet/core/look
function rlk:boss/scarlet/rig/tick
