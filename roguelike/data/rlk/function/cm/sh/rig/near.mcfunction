# round Z: this brain's rig, looked for within 8 blocks only (tools/cm_rig_near.mjs). Not all there -> rig/far.
scoreboard players operation #shId tmp = @s cmId
execute as @e[tag=rlk_sh_rig,distance=..8] if score @s cmId = #shId tmp run tag @s add rlk_sh_this
execute store result score #shCount tmp if entity @e[tag=rlk_sh_this,distance=..8]
execute unless score #shCount tmp matches 8 run function rlk:cm/sh/rig/far
