# #mmNew: player cell + zone states + door states folded into one number.
data remove storage rlk:pos p
execute at @e[tag=rlk_body,limit=1] summon minecraft:marker run function rlk:util/pos_at
execute store result score #cx mm run data get storage rlk:pos p[0]
execute store result score #cz mm run data get storage rlk:pos p[2]
function rlk:minimap/cell_index
scoreboard players operation #pc mm = #idx mm
scoreboard players operation #mmNew mm = #idx mm
scoreboard players set #c31 mm 31
execute as @e[tag=rlk_zone] run function rlk:minimap/sig_zone
execute as @e[tag=rlk_door] run function rlk:minimap/sig_door
