# @s = player. Into the arena: short blindness hides the jump; the avatar follows. #tpQ mb 1 (once): without a sign of it, for a scene whose black picture covers it
execute if score #tpQ mb matches 1 run return run function rlk:mboss/tp_quiet
effect give @s minecraft:blindness 1 0 true
function rlk:mboss/tp_start with storage rlk:mboss cur.start
function rlk:view/sync
execute at @s run playsound minecraft:entity.enderman.teleport hostile @s ~ ~ ~ 0.6 0.6
execute at @s run playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 0.6 0.7
