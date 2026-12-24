# The face 'closed' (stored hrRigFc = 2) in the current form. @s = the boss.
scoreboard players set @s hrRigFc 2
execute if score @s hrRigForm matches 1.. run return run item modify entity 524c4b4d-4852-4400-8000-000000000003 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/face_closed_g"}}
item modify entity 524c4b4d-4852-4400-8000-000000000003 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/face_closed"}}
