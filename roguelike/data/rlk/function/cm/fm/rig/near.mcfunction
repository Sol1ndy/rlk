# round Z: this brain's rig, looked for within 8 blocks only (tools/cm_rig_near.mjs). Not all there -> rig/far.
scoreboard players operation #fmId tmp = @s cmId
execute as @e[tag=rlk_fm_rig,distance=..8] if score @s cmId = #fmId tmp run tag @s add rlk_fm_this
execute store result score #fmCount tmp if entity @e[tag=rlk_fm_this,distance=..8]
execute unless score #fmCount tmp matches 8 run function rlk:cm/fm/rig/far
