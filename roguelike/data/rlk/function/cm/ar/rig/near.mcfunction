# round Z: this brain's rig, looked for within 8 blocks only (tools/cm_rig_near.mjs). Not all there -> rig/far.
scoreboard players operation #arId tmp = @s cmId
execute as @e[tag=rlk_ar_rig,distance=..8] if score @s cmId = #arId tmp run tag @s add rlk_ar_this
execute store result score #arCount tmp if entity @e[tag=rlk_ar_this,distance=..8]
execute unless score #arCount tmp matches 11 run function rlk:cm/ar/rig/far
