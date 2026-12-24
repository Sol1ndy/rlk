# RINGS pattern tick 60
execute if score #ph hr matches 7 if score #ultq hr matches 1 run scoreboard players set #done hr 1
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
