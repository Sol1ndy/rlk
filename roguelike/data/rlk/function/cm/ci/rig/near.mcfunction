# round Z: this brain's rig, looked for within 8 blocks only (tools/ch2mob/rig_near.py). Not all there -> rig/far
scoreboard players operation #c2r tmp = @s cmId
execute as @e[tag=rlk_ci_rig,distance=..8] if score @s cmId = #c2r tmp run tag @s add rlk_ci_this
execute store result score #c2n tmp if entity @e[tag=rlk_ci_this,distance=..8]
execute unless score #c2n tmp matches 2 run function rlk:cm/ci/rig/far
