# The counter (the judge with the gauge at 0; @s = body): cine (her hits refused, no balance damage), invulnerable (only the
# scripted true damage passes), the boss bars stay on; the sequence repel after G1, last after G2. Their HP beats come through #sq_sig.
function rlk:boss/scarlet/core/stop_move
scoreboard players set #ph hr 5
execute if score #gk hr matches 2 run scoreboard players set #ph hr 10
scoreboard players set #inv hr 1
tag @s add rlk_mb_inv
function rlk:mboss/cine/start
scoreboard players set #sqh hr 0
scoreboard players set #hp0 hr 0
scoreboard players set #gres hr 0
function rlk:boss/scarlet/shield/off
function rlk:boss/scarlet/rig/look/form/normal
tag @s remove rlk_hr_ghost
execute if score #gk hr matches 2 run return run function rlk:boss/scarlet/core/seq/last
function rlk:boss/scarlet/core/seq/repel
