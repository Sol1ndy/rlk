# Form ghost_far: every part its glowing twin (rlk:mboss/scarlet/ghost) in one colour, brightness 15, the blade's glow lilac (api.FORM_TINT). @s = the boss.
item modify entity 524c4b4d-4852-4400-8000-000000000000 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000001 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000002 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000003 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000008 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000009 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000000a contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000000b contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000000c contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000000d contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000000e contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000000f contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000014 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000015 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000016 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000017 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-000000000019 contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000001a contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000001b contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
item modify entity 524c4b4d-4852-4400-8000-00000000001c contents {type:"minecraft:set_components",components:{"minecraft:custom_model_data":{colors:[12617147]}}}
execute if score @s hrRigForm matches 1.. run return run function rlk:boss/scarlet/rig/m/form/ghost_far
scoreboard players set @s hrRigForm 2
function rlk:boss/scarlet/rig/m/all
