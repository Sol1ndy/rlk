# Internal: the blade glow (sword_glow): lilac in the ghost form, else the stored blade look.
execute if score @s hrRigForm matches 1 run return run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/glow_lilac"}}
execute if score @s hrRigBl matches 0 run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/empty"}}
execute if score @s hrRigBl matches 1 run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/glow_lilac"}}
execute if score @s hrRigBl matches 2 run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/glow_pink"}}
execute if score @s hrRigBl matches 3 run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/glow_violet"}}
execute if score @s hrRigBl matches 4 run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/glow_gold"}}
execute if score @s hrRigBl matches 5 run item modify entity 524c4b4d-4852-4400-8000-000000000018 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/glow_edge"}}
