# @s = brain, at @s (from cm/vis). Keeps the displays synced, faced and posed; AI lives in cm/cc/tick
function rlk:cm/cc/rig/near
tag @e[tag=rlk_cc_this,distance=..8] add rlk_cmsync
function rlk:cm/cc/rig/face
execute if score @s frzT matches 1.. run return run function rlk:cm/cc/rig/frozen
execute if score @s grgT matches 1.. run return run function rlk:cm/cc/rig/frozen
function rlk:cm/cc/rig/choose
execute unless score @s cmAP = #c2p tmp run function rlk:cm/cc/rig/apply
scoreboard players operation @s cmAP = #c2p tmp
execute if score @s cmAH matches 1 as @e[tag=rlk_cc_this,distance=..8,tag=rlk_cc_tint] run data modify entity @s item.components."minecraft:custom_model_data" set value {colors:[16777215]}
execute if score @s cmAH matches 1.. run scoreboard players remove @s cmAH 1
tag @e[tag=rlk_cc_this,distance=..8] remove rlk_cc_this
