# HCUT pattern tick 19
function rlk:boss/scarlet/p/hcut/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute at @s positioned ~ 201 ~ unless entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1,distance=..13] rotated as @s rotated ~ 0 positioned ^ ^ ^13 run tp @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] ~ ~ ~
execute at @s rotated as @s rotated ~ 0 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:46,c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/g_appear
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb19] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4848f,0.5048f,-0.2356f],left_rotation:[-0.6037f,0.6527f,-0.3681f,0.272f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
