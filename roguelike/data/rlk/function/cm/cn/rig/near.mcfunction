# round Z: this brain's rig, looked for within 8 blocks only (tools/cm_rig_near.mjs). Not all there -> rig/far.
scoreboard players operation #cnId tmp = @s cmId
execute as @e[tag=rlk_cn_rig,distance=..8] if score @s cmId = #cnId tmp run tag @s add rlk_cn_this
execute store result score #cnCount tmp if entity @e[tag=rlk_cn_this,distance=..8]
execute unless score #cnCount tmp matches 11 run function rlk:cm/cn/rig/far
