# BLUE 청광 돌파: one pattern tick (#pt hr = 1..32); events in k/<t>.
execute if score #pt hr matches 1..14 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 23..31 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 31 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/blue/k/4
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7045f,1.8315f,-0.1509f],left_rotation:[-0.6751f,0.2382f,-0.2104f,0.6658f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6943f,1.8405f,-0.1597f],left_rotation:[-0.6783f,0.2335f,-0.1999f,0.6675f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 run function rlk:boss/scarlet/p/blue/k/7
execute if score #pt hr matches 8 run function rlk:boss/scarlet/p/blue/k/8
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/blue/k/9
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/blue/k/10
execute if score #pt hr matches 11 run function rlk:boss/scarlet/p/blue/k/11
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/blue/k/12
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/blue/k/13
execute if score #pt hr matches 14 as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.618f,1.2693f,-0.6487f],left_rotation:[-0.1693f,0.0712f,-0.6866f,0.7035f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/blue/k/15
execute if score #pt hr matches 16 as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6198f,1.2624f,-0.6839f],left_rotation:[-0.1638f,0.0701f,-0.6879f,0.7036f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/blue/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/blue/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/blue/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/blue/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/blue/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/blue/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/blue/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/blue/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/blue/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/blue/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/blue/k/27
execute if score #pt hr matches 28 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_20]
execute if score #pt hr matches 29 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_bluer0r20]
execute if score #pt hr matches 30 run function rlk:boss/scarlet/ai/tail
execute if score #pt hr matches 32 run scoreboard players set #done hr 1
