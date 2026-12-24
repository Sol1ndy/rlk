# KCUT pattern tick 3
function rlk:boss/scarlet/fx/follow_on
function rlk:boss/scarlet/rig/anchor/head
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/yellow_tell {t:110}
function rlk:boss/scarlet/fx/follow_off
function rlk:boss/scarlet/rig/outline {c:16770416,t:10,s:94}
execute at @s run function rlk:boss/scarlet/fx/snd/yellow_chime
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gold
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gold
