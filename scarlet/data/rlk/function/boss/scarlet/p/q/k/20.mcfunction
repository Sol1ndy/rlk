# Q pattern tick 20
function rlk:boss/scarlet/rig/look/form/normal
tag @s remove rlk_hr_ghost
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 202 ~ run function rlk:boss/scarlet/fx/p/claw_streaks {r:12}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadr_v2"}}
execute if score #ph hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:1}
execute unless score #ph hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:3}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
execute at @s rotated as @s rotated ~ 0 positioned ^0.664 ^0.618 ^-0.283 run function rlk:boss/scarlet/core/sw/rib
