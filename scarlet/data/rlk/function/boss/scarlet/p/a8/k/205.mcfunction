# A8 pattern tick 205.
execute at @s positioned ~ 201.62 ~ rotated as @a[tag=player,limit=1] rotated ~ 0 run function rlk:boss/scarlet/fx/p/slam
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:field/reeds/cut_2
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:16}
execute at @s run function rlk:boss/scarlet/fx/snd/a4_impact
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~48 0 positioned ^ ^ ^5.2 positioned ~ 201 ~ run function rlk:boss/scarlet/g/bolt
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b203] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.091f,1.3812f,-0.1972f],left_rotation:[0.2326f,-0.7276f,0.609f,-0.2135f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_195,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_195,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_204] remove rlk_hr_trr
execute at @s rotated as @s rotated ~ 0 positioned ^0.189 ^1.251 ^-0.225 run function rlk:boss/scarlet/core/sw/rib
