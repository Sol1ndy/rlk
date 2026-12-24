# A13 pattern tick 242.
function rlk:boss/scarlet/shield/judge
execute if score #gres hr matches 2 run function rlk:boss/scarlet/p/a13/fail
execute if score #gres hr matches 1 run scoreboard players set #done hr 1
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_trkfb] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_trkfbh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhb_v2"}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.061 ^1.283 ^0.676 run function rlk:boss/scarlet/core/sw/rib
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
