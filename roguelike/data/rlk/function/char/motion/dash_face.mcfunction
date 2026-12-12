# Turn the dash clip basis (and the rig) toward the dash direction.
$execute as @e[tag=rlk_pm_basis,limit=1] at @s run tp @s ~ ~ ~ facing ~$(dx) ~ ~$(dz)
execute rotated as @e[tag=rlk_pm_basis,limit=1] rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_pm] run rotate @s ~ 0
