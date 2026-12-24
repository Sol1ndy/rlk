# A13 pattern tick 4.
execute at @s rotated as @s rotated ~ 0 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:3}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b1]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_2] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
function rlk:boss/scarlet/rig/look/form/fade3
