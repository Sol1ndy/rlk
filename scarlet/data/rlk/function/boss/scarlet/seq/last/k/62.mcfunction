# last: the timeline at #sq 62 (@s = the body).
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_by] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[-0.00016f,0.99969f,0.00683f,0.02391f],scale:[0.3f,0.3f,5.857f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {view_range:2f}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1 ^0 ^1.5 run function rlk:field/reeds/cut_5
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.35 ^0.05 ^0.3 rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:14}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.3 ^1 ^4.4 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_catch
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.62 ^1.14 ^4.12 run playsound minecraft:block.bamboo_wood.hit hostile @a[tag=player] ~ ~ ~ 1 1.2 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.62 ^1.14 ^4.12 run playsound minecraft:block.wooden_button.click_on hostile @a[tag=player] ~ ~ ~ 0.8 0.7 0.27
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {view_range:3f}
