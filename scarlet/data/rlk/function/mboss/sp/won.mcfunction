# The fight is over (mboss/main: the body is gone while #mbOn 1; start_cancel). The fight ends where the player stands,
# the arena forceload goes. Killed (#mbKilled 1): sp/won_kill (returns 1); else the cancel line (returns 0).
function rlk:mboss/cleanup_fight
execute in minecraft:overworld run function rlk:mboss/ar/fl_off
scoreboard players set #spOn mb 0
execute if score #mbKilled mb matches 1 run return run function rlk:mboss/sp/won_kill
function rlk:mboss/sp/won_cancel
return 0
