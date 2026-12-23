# ULT 공간 참: one pattern tick (#pt hr = 1..58); events in k/<t>.
execute if score #pt hr matches 1..17 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 47..57 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 55..57 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 6 run function rlk:boss/scarlet/p/ult/k/6
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3133f,0.7711f,0.0628f],left_rotation:[-0.6291f,-0.7007f,0.3228f,0.0951f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3118f,0.7646f,0.0561f],left_rotation:[-0.6293f,-0.7007f,0.3225f,0.0948f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3102f,0.7581f,0.0495f],left_rotation:[-0.6295f,-0.7008f,0.3221f,0.0945f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 10 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3122f,0.75f,0.0425f],left_rotation:[-0.6289f,-0.7018f,0.3234f,0.0862f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 11 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3143f,0.7419f,0.0356f],left_rotation:[-0.6282f,-0.7028f,0.3246f,0.0779f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/ult/k/12
execute if score #pt hr matches 13 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3168f,0.7294f,-0.0019f],left_rotation:[-0.6291f,-0.7049f,0.3229f,0.056f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 14 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3209f,0.7255f,-0.011f],left_rotation:[-0.6307f,-0.705f,0.3197f,0.0544f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 15 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3249f,0.7217f,-0.02f],left_rotation:[-0.6323f,-0.7051f,0.3166f,0.0529f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 16 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.329f,0.7178f,-0.029f],left_rotation:[-0.634f,-0.7051f,0.3135f,0.0513f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 17 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.333f,0.714f,-0.0381f],left_rotation:[-0.6356f,-0.7052f,0.3103f,0.0498f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 18 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3421f,0.7123f,-0.0473f],left_rotation:[-0.6353f,-0.7053f,0.3104f,0.0507f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/ult/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/ult/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/ult/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/ult/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/ult/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/ult/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/ult/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/ult/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/ult/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/ult/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/ult/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/ult/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/ult/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/ult/k/32
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/ult/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/ult/k/34
execute if score #pt hr matches 35 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7987f,1.1256f,-0.0907f],left_rotation:[-0.6394f,0.5431f,-0.302f,0.4528f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 36 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8045f,1.1141f,-0.0903f],left_rotation:[-0.6468f,0.5416f,-0.2855f,0.4548f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 37 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8103f,1.1025f,-0.0899f],left_rotation:[-0.654f,0.5398f,-0.2688f,0.4567f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 38 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8167f,1.0908f,-0.0895f],left_rotation:[-0.6575f,0.5389f,-0.2602f,0.4578f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 39 as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8306f,1.0856f,-0.0941f],left_rotation:[-0.6561f,0.5385f,-0.2637f,0.4583f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 40 run function rlk:boss/scarlet/p/ult/k/40
execute if score #pt hr matches 41 run function rlk:boss/scarlet/p/ult/k/41
execute if score #pt hr matches 42 run function rlk:boss/scarlet/p/ult/k/42
execute if score #pt hr matches 43 run function rlk:boss/scarlet/p/ult/k/43
execute if score #pt hr matches 44 run function rlk:boss/scarlet/p/ult/k/44
execute if score #pt hr matches 45 run function rlk:boss/scarlet/p/ult/k/45
execute if score #pt hr matches 46 run function rlk:boss/scarlet/p/ult/k/46
execute if score #pt hr matches 47 run function rlk:boss/scarlet/p/ult/k/47
execute if score #pt hr matches 48 run function rlk:boss/scarlet/p/ult/k/48
execute if score #pt hr matches 49 run function rlk:boss/scarlet/p/ult/k/49
execute if score #pt hr matches 50 run function rlk:boss/scarlet/p/ult/k/50
execute if score #pt hr matches 51 run function rlk:boss/scarlet/p/ult/k/51
execute if score #pt hr matches 52 run function rlk:boss/scarlet/p/ult/k/52
execute if score #pt hr matches 53 run function rlk:boss/scarlet/p/ult/k/53
execute if score #pt hr matches 54 run function rlk:boss/scarlet/p/ult/k/54
execute if score #pt hr matches 58 run scoreboard players set #done hr 1
