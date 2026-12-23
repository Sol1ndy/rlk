# KCUT 황광 난참: one pattern tick (#pt hr = 1..34); events in k/<t>.
execute if score #pt hr matches 1..14 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 23..33 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 31..33 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 3 run function rlk:boss/scarlet/p/kcut/k/3
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/kcut/k/4
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3422f,0.8683f,-0.1203f],left_rotation:[-0.7025f,0.4623f,-0.0809f,0.5351f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.342f,0.8705f,-0.1217f],left_rotation:[-0.7028f,0.4624f,-0.0783f,0.535f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3418f,0.8728f,-0.1232f],left_rotation:[-0.703f,0.4624f,-0.0758f,0.5349f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3393f,0.8703f,-0.1253f],left_rotation:[-0.7036f,0.4665f,-0.0705f,0.5314f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/kcut/k/9
execute if score #pt hr matches 10 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3304f,0.8484f,-0.1093f],left_rotation:[-0.7046f,0.4792f,-0.06f,0.5199f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 11 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.326f,0.8374f,-0.1013f],left_rotation:[-0.705f,0.4855f,-0.0548f,0.5141f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/kcut/k/12
execute if score #pt hr matches 13 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3191f,0.815f,-0.0815f],left_rotation:[-0.7059f,0.4933f,-0.0402f,0.5066f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 14 as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3175f,0.8044f,-0.0704f],left_rotation:[-0.7064f,0.4954f,-0.0311f,0.5045f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/kcut/k/15
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/kcut/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/kcut/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/kcut/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/kcut/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/kcut/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/kcut/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/kcut/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/kcut/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/kcut/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/kcut/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/kcut/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/kcut/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/kcut/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/kcut/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/kcut/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/kcut/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/kcut/k/32
execute if score #pt hr matches 33 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_25]
execute if score #pt hr matches 34 run scoreboard players set #done hr 1
