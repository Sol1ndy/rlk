# round Z: this brain's rig, looked for within 8 blocks only (tools/cm_rig_near.mjs). Not all there -> rig/far.
scoreboard players operation #swId tmp = @s cmId
execute as @e[tag=rlk_sw_rig,distance=..8] if score @s cmId = #swId tmp run tag @s add rlk_sw_this
execute store result score #swCount tmp if entity @e[tag=rlk_sw_this,distance=..8]
execute unless score #swCount tmp matches 8 run function rlk:cm/sw/rig/far
