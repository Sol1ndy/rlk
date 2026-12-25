# The set at tick 1758 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1758]
function rlk:view/moon/ready {x:889.001d,y:218.001d,z:-33.999d,s:1}
execute positioned 889.001 218.001 -33.999 rotated 0 0 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 889.001 218.001 -33.999 rotated 0 0 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1758] run data merge entity @s {view_range:3f}
