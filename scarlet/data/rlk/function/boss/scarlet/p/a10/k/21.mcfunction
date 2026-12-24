# A10 pattern tick 21
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/a10_fall {n:1}
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:35,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a10
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.052f,0.9153f,0.7643f],left_rotation:[0.2419f,0f,0f,0.9703f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1544f,1.1826f,0.5006f],left_rotation:[-0.1562f,0.1884f,0.6454f,0.7236f],scale:[0.3221f,0.5f,1.97f],right_rotation:[0f,-0.012f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1365f,1.1535f,0.4323f],left_rotation:[-0.1043f,0.1358f,0.6548f,0.7362f],scale:[0.3283f,0.5f,2.0074f],right_rotation:[0f,-0.0093f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1203f,1.1398f,0.3781f],left_rotation:[-0.0519f,0.0823f,0.6604f,0.7446f],scale:[0.333f,0.5f,2.0356f],right_rotation:[0f,-0.0065f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1017f,1.1371f,0.342f],left_rotation:[0.0008f,0.0283f,0.6622f,0.7488f],scale:[0.336f,0.5f,2.0539f],right_rotation:[0f,-0.0036f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0844f,1.1391f,0.3265f],left_rotation:[0.0534f,-0.0259f,0.6601f,0.7488f],scale:[0.3374f,0.5f,2.062f],right_rotation:[0f,-0.0008f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0678f,1.1396f,0.3319f],left_rotation:[0.1057f,-0.08f,0.6541f,0.7447f],scale:[0.337f,0.5f,2.0597f],right_rotation:[0f,0.0021f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0514f,1.1324f,0.3569f],left_rotation:[0.1575f,-0.1335f,0.6443f,0.7364f],scale:[0.3349f,0.5f,2.0469f],right_rotation:[0f,0.0049f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
