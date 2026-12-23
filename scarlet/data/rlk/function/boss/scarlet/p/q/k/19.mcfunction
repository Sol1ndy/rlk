# Q pattern tick 19
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:22,tell:1,dmg:42}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/q
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5611f,0.6579f,-0.1604f],left_rotation:[0.2328f,-0.9041f,0.2088f,-0.2912f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_16]
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_19,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2177f,1.0301f,0.2878f],left_rotation:[0.6208f,0.7141f,0.1549f,0.2838f],scale:[0.3288f,0.34f,2.1012f],right_rotation:[0f,0.0172f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_19,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2389f,0.8632f,0.2393f],left_rotation:[0.6316f,0.6932f,0.1388f,0.3182f],scale:[0.3235f,0.34f,2.1018f],right_rotation:[0f,0.0209f,0f,0.9998f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.664 ^0.618 ^-0.283 run function rlk:boss/scarlet/core/sw/rib
