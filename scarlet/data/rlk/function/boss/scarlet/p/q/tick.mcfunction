# Q 자영 포박 · 천공 낙월: one pattern tick (#pt hr = 1..111); events in k/<t>.
execute if score #pt hr matches 1..12 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 22..33 unless score #q_hit hr matches 1 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 32..33 unless score #q_hit hr matches 1 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 31..35 if score #q_hit hr matches 1 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 44..51 if score #q_hit hr matches 1 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 60..66 if score #q_hit hr matches 1 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 73..87 if score #q_hit hr matches 1 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 96..110 if score #q_hit hr matches 1 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 106..110 if score #q_hit hr matches 1 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/q/k/4
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.745f,0.6637f,-0.3282f],left_rotation:[0.2222f,-0.8387f,0.2474f,-0.4313f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7476f,0.6646f,-0.3386f],left_rotation:[0.2281f,-0.8414f,0.2445f,-0.4246f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7501f,0.6654f,-0.349f],left_rotation:[0.2339f,-0.844f,0.2415f,-0.4178f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 run function rlk:boss/scarlet/p/q/k/8
execute if score #pt hr matches 9 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.756f,0.6694f,-0.3773f],left_rotation:[0.247f,-0.8487f,0.2371f,-0.403f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 10 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7589f,0.6714f,-0.3915f],left_rotation:[0.2535f,-0.8509f,0.2348f,-0.3956f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 11 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7619f,0.6735f,-0.4056f],left_rotation:[0.26f,-0.8531f,0.2325f,-0.3881f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 12 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7648f,0.6755f,-0.4198f],left_rotation:[0.2665f,-0.8551f,0.2302f,-0.3806f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/q/k/13
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/q/k/14
execute if score #pt hr matches 15 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5969f,0.8913f,-0.3028f],left_rotation:[0.3227f,-0.8755f,0.1588f,-0.3227f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/q/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/q/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/q/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/q/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/q/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/q/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/q/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/q/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/q/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/q/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/q/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/q/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/q/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/q/k/29
execute if score #pt hr matches 30 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5596f,1.5359f,0.2644f],left_rotation:[-0.4863f,-0.5055f,-0.0759f,0.7086f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/q/k/31
execute if score #pt hr matches 32 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5831f,1.5399f,0.2609f],left_rotation:[-0.49f,-0.5038f,-0.0719f,0.7077f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 33 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5948f,1.5418f,0.2591f],left_rotation:[-0.4919f,-0.5029f,-0.0699f,0.7073f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/q/k/34
execute if score #pt hr matches 35 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6183f,1.5458f,0.2556f],left_rotation:[-0.4955f,-0.5012f,-0.0659f,0.7063f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 36 run function rlk:boss/scarlet/p/q/k/36
execute if score #pt hr matches 37 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.633f,1.5545f,0.2553f],left_rotation:[-0.4978f,-0.5006f,-0.0637f,0.7054f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 38 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6403f,1.5589f,0.2551f],left_rotation:[-0.4989f,-0.5003f,-0.0627f,0.7049f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 39 run function rlk:boss/scarlet/p/q/k/39
execute if score #pt hr matches 40 run function rlk:boss/scarlet/p/q/k/40
execute if score #pt hr matches 41 run function rlk:boss/scarlet/p/q/k/41
execute if score #pt hr matches 42 run function rlk:boss/scarlet/p/q/k/42
execute if score #pt hr matches 43 run function rlk:boss/scarlet/p/q/k/43
execute if score #pt hr matches 44 run function rlk:boss/scarlet/p/q/k/44
execute if score #pt hr matches 45 run function rlk:boss/scarlet/p/q/k/45
execute if score #pt hr matches 46 run function rlk:boss/scarlet/p/q/k/46
execute if score #pt hr matches 47 run function rlk:boss/scarlet/p/q/k/47
execute if score #pt hr matches 48 run function rlk:boss/scarlet/p/q/k/48
execute if score #pt hr matches 49 run function rlk:boss/scarlet/p/q/k/49
execute if score #pt hr matches 50 run function rlk:boss/scarlet/p/q/k/50
execute if score #pt hr matches 51 run function rlk:boss/scarlet/p/q/k/51
execute if score #pt hr matches 52 run function rlk:boss/scarlet/p/q/k/52
execute if score #pt hr matches 53 run function rlk:boss/scarlet/p/q/k/53
execute if score #pt hr matches 54 run function rlk:boss/scarlet/p/q/k/54
execute if score #pt hr matches 55 run function rlk:boss/scarlet/p/q/k/55
execute if score #pt hr matches 56 run function rlk:boss/scarlet/p/q/k/56
execute if score #pt hr matches 57 run function rlk:boss/scarlet/p/q/k/57
execute if score #pt hr matches 58 run function rlk:boss/scarlet/p/q/k/58
execute if score #pt hr matches 59 run function rlk:boss/scarlet/p/q/k/59
execute if score #pt hr matches 60 run function rlk:boss/scarlet/p/q/k/60
execute if score #pt hr matches 61 run function rlk:boss/scarlet/p/q/k/61
execute if score #pt hr matches 62 run function rlk:boss/scarlet/p/q/k/62
execute if score #pt hr matches 63 run function rlk:boss/scarlet/p/q/k/63
execute if score #pt hr matches 64 run function rlk:boss/scarlet/p/q/k/64
execute if score #pt hr matches 65 run function rlk:boss/scarlet/p/q/k/65
execute if score #pt hr matches 66 run function rlk:boss/scarlet/p/q/k/66
execute if score #pt hr matches 67 run function rlk:boss/scarlet/p/q/k/67
execute if score #pt hr matches 68 run function rlk:boss/scarlet/p/q/k/68
execute if score #pt hr matches 69 run function rlk:boss/scarlet/p/q/k/69
execute if score #pt hr matches 70 run function rlk:boss/scarlet/p/q/k/70
execute if score #pt hr matches 71 run function rlk:boss/scarlet/p/q/k/71
execute if score #pt hr matches 72 run function rlk:boss/scarlet/p/q/k/72
execute if score #pt hr matches 73 run function rlk:boss/scarlet/p/q/k/73
execute if score #pt hr matches 74 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4201f,2.2551f,0.0559f],left_rotation:[-0.4961f,0.5107f,0.381f,0.5898f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 75 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4228f,2.2533f,0.0567f],left_rotation:[-0.4952f,0.5131f,0.3824f,0.5877f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 76 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4255f,2.2516f,0.0575f],left_rotation:[-0.4943f,0.5154f,0.3838f,0.5855f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 77 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4281f,2.2498f,0.0583f],left_rotation:[-0.4934f,0.5177f,0.3852f,0.5833f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 78 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4269f,2.2484f,0.061f],left_rotation:[-0.4942f,0.5164f,0.3846f,0.5841f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 79 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4256f,2.247f,0.0638f],left_rotation:[-0.495f,0.5151f,0.384f,0.585f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 80 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4199f,2.2562f,0.0685f],left_rotation:[-0.5004f,0.5057f,0.3798f,0.5913f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 81 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4142f,2.2654f,0.0732f],left_rotation:[-0.5057f,0.4961f,0.3755f,0.5976f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 82 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4086f,2.2746f,0.0779f],left_rotation:[-0.5109f,0.4865f,0.3712f,0.6038f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 83 run function rlk:boss/scarlet/p/q/k/83
execute if score #pt hr matches 84 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3955f,2.2915f,0.0821f],left_rotation:[-0.5216f,0.4678f,0.3638f,0.6138f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 85 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3891f,2.2958f,0.0793f],left_rotation:[-0.5241f,0.4641f,0.3633f,0.6148f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 86 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3816f,2.2982f,0.0729f],left_rotation:[-0.5221f,0.4687f,0.3692f,0.6094f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 87 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.373f,2.298f,0.0651f],left_rotation:[-0.5156f,0.481f,0.3814f,0.5978f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 88 run function rlk:boss/scarlet/p/q/k/88
execute if score #pt hr matches 89 if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3587f,2.2938f,0.051f],left_rotation:[-0.4995f,0.5076f,0.4069f,0.572f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 90 run function rlk:boss/scarlet/p/q/k/90
execute if score #pt hr matches 91 run function rlk:boss/scarlet/p/q/k/91
execute if score #pt hr matches 92 run function rlk:boss/scarlet/p/q/k/92
execute if score #pt hr matches 93 run function rlk:boss/scarlet/p/q/k/93
execute if score #pt hr matches 94 run function rlk:boss/scarlet/p/q/k/94
execute if score #pt hr matches 95 run function rlk:boss/scarlet/p/q/k/95
execute if score #pt hr matches 96 run function rlk:boss/scarlet/p/q/k/96
execute if score #pt hr matches 97 run function rlk:boss/scarlet/p/q/k/97
execute if score #pt hr matches 98 run function rlk:boss/scarlet/p/q/k/98
execute if score #pt hr matches 99 run function rlk:boss/scarlet/p/q/k/99
execute if score #pt hr matches 100 run function rlk:boss/scarlet/p/q/k/100
execute if score #pt hr matches 101 run function rlk:boss/scarlet/p/q/k/101
execute if score #pt hr matches 102 if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94]
execute if score #pt hr matches 105 run function rlk:boss/scarlet/p/q/k/105
execute if score #pt hr matches 111 run scoreboard players set #done hr 1
