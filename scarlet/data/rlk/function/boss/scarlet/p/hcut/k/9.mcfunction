# HCUT pattern tick 9
scoreboard players operation #hcut_hp hr = @s mhpC
function rlk:boss/scarlet/rig/flash_off
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/fade2
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/fade2
