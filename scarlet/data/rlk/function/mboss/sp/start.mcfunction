# {id} (any executor; a player tagged player must exist): start the special fight <id>. Refused while a fight runs or a
# start waits for its arena, and while the map (rlk:field/build/*, the valley and this arena) is being built: the flow
# keeps the player in its hold cage then, and a fight would pull the player away from it. cur = sbyid.<id>; the arena of
# the entry is forceloaded (ar/fl_on), then sp/try.
# #spOk mb 1 when the start was accepted (the fight may still be waiting for its arena), else 0. A refusal says nothing
# (the flow goes back to the entrance: flow/arena/enter; the test command tells why: test/refused).
scoreboard players set #spOk mb 0
execute unless entity @a[tag=player,limit=1] run return 0
execute if score #mbOn mb matches 1 run return 0
execute if score #spWait mb matches 1 run return 0
execute unless score #fieldBuilt field matches 1 run return 0
$execute unless data storage rlk:mboss sbyid.$(id) run return 0
data remove storage rlk:mboss cur
$data modify storage rlk:mboss cur set from storage rlk:mboss sbyid.$(id)
scoreboard players set #spOn mb 1
scoreboard players set #spOk mb 1
# the last piece of a won fight may still play (its scene leaves it to end by itself): a new fight begins in silence
stopsound @a[tag=player] record
scoreboard players set #spWaitN mb 0
scoreboard players set #mbFail mb 0
scoreboard players set #mbLd mb 0
execute store result score #mbAr mb run data get storage rlk:mboss cur.ar
execute in minecraft:overworld run function rlk:mboss/ar/fl_on
function rlk:mboss/sp/try
