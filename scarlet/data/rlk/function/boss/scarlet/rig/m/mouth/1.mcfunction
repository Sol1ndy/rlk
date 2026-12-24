# Her mouth while she speaks: half open (rlk:view/talk/mouth); not in a glowing form, not with her eyes closed. @s = the boss.
execute if score @s hrRigForm matches 1.. run return 0
execute if score @s hrRigFc matches 0 run return run item modify entity 524c4b4d-4852-4400-8000-000000000003 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/face_calm_m1"}}
execute if score @s hrRigFc matches 1 run return run item modify entity 524c4b4d-4852-4400-8000-000000000003 contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/face_smile_m1"}}
