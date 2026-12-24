# ending: the timeline at #sq 24 (@s = the body).
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_16]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_17,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_17,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.1 ^1.3 run function rlk:boss/scarlet/fx/p/dust_ring {r:8}
function rlk:boss/scarlet/seq/ending/m/up
function rlk:boss/scarlet/fx/snd/step_light
