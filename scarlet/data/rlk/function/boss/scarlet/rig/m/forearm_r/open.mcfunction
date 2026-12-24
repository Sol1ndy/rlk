# The forearm_r hand 'open' (stored hrRigHR = 0) in the current form. @s = the boss.
scoreboard players set @s hrRigHR 0
execute if score @s hrRigForm matches 1.. run return run item modify entity 524c4b4d-4852-4400-8000-000000000009 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/forearm_r_open_g"}}
item modify entity 524c4b4d-4852-4400-8000-000000000009 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/forearm_r_open"}}
