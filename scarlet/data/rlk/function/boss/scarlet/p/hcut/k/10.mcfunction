# HCUT pattern tick 10
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5]
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gone
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gone
