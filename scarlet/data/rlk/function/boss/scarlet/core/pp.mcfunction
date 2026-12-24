# hr_design §1.5: a perfect parry on the running pattern's last / single hit (@s = body; the pattern's PP window): she
# flinches (clip flinch) and the pattern ends 6 t later (core/ppf instead of its tick).
execute if score #ppf hr matches 1.. run return 0
scoreboard players set #ppf hr 6
function rlk:boss/scarlet/core/stop_move
function rlk:boss/scarlet/rig/play/flinch
kill @e[type=minecraft:item_display,tag=rlk_hr_trb]
kill @e[type=minecraft:item_display,tag=rlk_hr_trl]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trf,tag=rlk_hr_trsu,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trf,tag=rlk_hr_trsr,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trf,tag=rlk_hr_trst,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trf,tag=rlk_hr_trsb,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trq,tag=rlk_hr_trsu,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trq,tag=rlk_hr_trsr,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trq,tag=rlk_hr_trst,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadt_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_trq,tag=rlk_hr_trsb,tag=rlk_hr_trr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadb_p1"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_trr] remove rlk_hr_trr
tag @e[type=minecraft:item_display,tag=rlk_hr_trg] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tri] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p2"}}
execute if score @s hrRigForm matches 1.. unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
function rlk:view/post/fov_off
