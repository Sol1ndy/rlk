# NB 낙월 사선: one pattern tick (#pt hr = 1..52); events in k/<t>.
execute if score #pt hr matches 1 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 8..12 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 21..22 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 31..32 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 41..51 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 49..51 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 2 run function rlk:boss/scarlet/p/nb/k/2
execute if score #pt hr matches 5 at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
execute if score #pt hr matches 6 run function rlk:boss/scarlet/p/nb/k/6
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5202f,1.5296f,0.253f],left_rotation:[-0.4792f,-0.509f,-0.0839f,0.71f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 run function rlk:boss/scarlet/p/nb/k/8
execute if score #pt hr matches 9 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5474f,1.5398f,0.2479f],left_rotation:[-0.4843f,-0.5064f,-0.0782f,0.7091f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 10 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.561f,1.5449f,0.2454f],left_rotation:[-0.4868f,-0.5051f,-0.0754f,0.7086f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 11 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5746f,1.5499f,0.2429f],left_rotation:[-0.4893f,-0.5038f,-0.0725f,0.7081f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 12 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5882f,1.555f,0.2404f],left_rotation:[-0.4918f,-0.5025f,-0.0696f,0.7076f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/nb/k/13
execute if score #pt hr matches 14 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6161f,1.562f,0.2341f],left_rotation:[-0.4958f,-0.5015f,-0.0659f,0.7059f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 15 as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6298f,1.5649f,0.2319f],left_rotation:[-0.4979f,-0.5008f,-0.0638f,0.7052f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/nb/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/nb/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/nb/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/nb/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/nb/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/nb/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/nb/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/nb/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/nb/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/nb/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/nb/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/nb/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/nb/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/nb/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/nb/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/nb/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/nb/k/32
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/nb/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/nb/k/34
execute if score #pt hr matches 35 run function rlk:boss/scarlet/p/nb/k/35
execute if score #pt hr matches 36 run function rlk:boss/scarlet/p/nb/k/36
execute if score #pt hr matches 37 run function rlk:boss/scarlet/p/nb/k/37
execute if score #pt hr matches 38 run function rlk:boss/scarlet/p/nb/k/38
execute if score #pt hr matches 39 run function rlk:boss/scarlet/p/nb/k/39
execute if score #pt hr matches 40 run function rlk:boss/scarlet/p/nb/k/40
execute if score #pt hr matches 41 run function rlk:boss/scarlet/p/nb/k/41
execute if score #pt hr matches 42 run function rlk:boss/scarlet/p/nb/k/42
execute if score #pt hr matches 43 run function rlk:boss/scarlet/p/nb/k/43
execute if score #pt hr matches 44 run function rlk:boss/scarlet/p/nb/k/44
execute if score #pt hr matches 45 run function rlk:boss/scarlet/p/nb/k/45
execute if score #pt hr matches 46 run function rlk:boss/scarlet/p/nb/k/46
execute if score #pt hr matches 47 run function rlk:boss/scarlet/p/nb/k/47
execute if score #pt hr matches 48 run function rlk:boss/scarlet/ai/tail
execute if score #pt hr matches 49 run function rlk:boss/scarlet/p/nb/k/49
execute if score #pt hr matches 50 run function rlk:boss/scarlet/p/nb/k/50
execute if score #pt hr matches 51 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38]
execute if score #pt hr matches 52 run scoreboard players set #done hr 1
execute if score #pt hr matches 53 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39]
execute if score #pt hr matches 54 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40]
