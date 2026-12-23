# TRI 돌진 삼월참: one pattern tick (#pt hr = 1..70); events in k/<t>.
execute if score #pt hr matches 1..6 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 1..11 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..6] run function rlk:mboss/mv/step {d:0.3}
execute if score #pt hr matches 15..31 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 16..36 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #pt hr matches 39..41 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 40..46 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #pt hr matches 49..53 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 50..58 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #pt hr matches 61..62 if score #pp hr matches 1 run function rlk:boss/scarlet/core/pp
execute if score #pt hr matches 61..69 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 69 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 3 run function rlk:boss/scarlet/p/tri/k/3
execute if score #pt hr matches 4 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5241f,0.8016f,-0.0701f],left_rotation:[-0.0839f,0.084f,0.0072f,0.9929f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5208f,0.7919f,-0.0864f],left_rotation:[-0.0897f,0.0897f,0.0082f,0.9919f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5175f,0.7823f,-0.1028f],left_rotation:[-0.0954f,0.0954f,0.0092f,0.9908f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 run function rlk:boss/scarlet/p/tri/k/7
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5337f,0.7607f,-0.132f],left_rotation:[-0.1006f,0.1006f,0.0102f,0.9898f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/tri/k/9
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/tri/k/10
execute if score #pt hr matches 11 run function rlk:boss/scarlet/p/tri/k/11
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/tri/k/12
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/tri/k/13
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/tri/k/14
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/tri/k/15
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/tri/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/tri/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/tri/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/tri/k/19
execute if score #pt hr matches 20 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0078f,1.3432f,0.7579f],left_rotation:[-0.2137f,-0.1319f,0.1318f,0.9589f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/tri/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/tri/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/tri/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/tri/k/24
execute if score #pt hr matches 25 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.2583f,1.4088f,0.3858f],left_rotation:[-0.5522f,-0.3525f,0.0753f,0.7517f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 26 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.2901f,1.3871f,0.3509f],left_rotation:[-0.5643f,-0.3978f,0.0537f,0.7214f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 27 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3177f,1.3586f,0.3158f],left_rotation:[-0.5701f,-0.4363f,0.0374f,0.6951f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 28 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3369f,1.3329f,0.2864f],left_rotation:[-0.5684f,-0.4599f,0.0283f,0.6816f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 29 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3561f,1.3072f,0.2569f],left_rotation:[-0.5663f,-0.4832f,0.0191f,0.6674f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 30 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3711f,1.2868f,0.2329f],left_rotation:[-0.5649f,-0.4959f,0.0137f,0.6594f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/tri/k/31
execute if score #pt hr matches 32 as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3898f,1.2629f,0.2043f],left_rotation:[-0.5665f,-0.5081f,-0.0021f,0.6488f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/tri/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/tri/k/34
execute if score #pt hr matches 35 run function rlk:boss/scarlet/p/tri/k/35
execute if score #pt hr matches 36 run function rlk:boss/scarlet/p/tri/k/36
execute if score #pt hr matches 37 run function rlk:boss/scarlet/p/tri/k/37
execute if score #pt hr matches 38 run function rlk:boss/scarlet/p/tri/k/38
execute if score #pt hr matches 39 run function rlk:boss/scarlet/p/tri/k/39
execute if score #pt hr matches 40 run function rlk:boss/scarlet/p/tri/k/40
execute if score #pt hr matches 41 run function rlk:boss/scarlet/p/tri/k/41
execute if score #pt hr matches 42 run function rlk:boss/scarlet/p/tri/k/42
execute if score #pt hr matches 43 run function rlk:boss/scarlet/p/tri/k/43
execute if score #pt hr matches 44 run function rlk:boss/scarlet/p/tri/k/44
execute if score #pt hr matches 45 run function rlk:boss/scarlet/p/tri/k/45
execute if score #pt hr matches 46 run function rlk:boss/scarlet/p/tri/k/46
execute if score #pt hr matches 47 run function rlk:boss/scarlet/p/tri/k/47
execute if score #pt hr matches 48 run function rlk:boss/scarlet/p/tri/k/48
execute if score #pt hr matches 49 run function rlk:boss/scarlet/p/tri/k/49
execute if score #pt hr matches 50 run function rlk:boss/scarlet/p/tri/k/50
execute if score #pt hr matches 51 run function rlk:boss/scarlet/p/tri/k/51
execute if score #pt hr matches 52 run function rlk:boss/scarlet/p/tri/k/52
execute if score #pt hr matches 53 run function rlk:boss/scarlet/p/tri/k/53
execute if score #pt hr matches 54 run function rlk:boss/scarlet/p/tri/k/54
execute if score #pt hr matches 55 run function rlk:boss/scarlet/p/tri/k/55
execute if score #pt hr matches 56 run function rlk:boss/scarlet/p/tri/k/56
execute if score #pt hr matches 57 run function rlk:boss/scarlet/p/tri/k/57
execute if score #pt hr matches 58 run function rlk:boss/scarlet/p/tri/k/58
execute if score #pt hr matches 59 run function rlk:boss/scarlet/p/tri/k/59
execute if score #pt hr matches 60 run function rlk:boss/scarlet/p/tri/k/60
execute if score #pt hr matches 61 run function rlk:boss/scarlet/p/tri/k/61
execute if score #pt hr matches 62 run function rlk:boss/scarlet/p/tri/k/62
execute if score #pt hr matches 63 run function rlk:boss/scarlet/p/tri/k/63
execute if score #pt hr matches 64 run function rlk:boss/scarlet/p/tri/k/64
execute if score #pt hr matches 65 run function rlk:boss/scarlet/p/tri/k/65
execute if score #pt hr matches 66 run function rlk:boss/scarlet/p/tri/k/66
execute if score #pt hr matches 67 run function rlk:boss/scarlet/p/tri/k/67
execute if score #pt hr matches 68 run function rlk:boss/scarlet/p/tri/k/68
execute if score #pt hr matches 70 run scoreboard players set #done hr 1
