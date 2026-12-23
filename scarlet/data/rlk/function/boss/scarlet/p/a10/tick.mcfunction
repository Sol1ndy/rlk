# A10 황광 낙참: one pattern tick (#pt hr = 1..32); events in k/<t>.
execute if score #pt hr matches 1 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 9..13 run function rlk:boss/scarlet/p/a10/drift
execute if score #pt hr matches 9..13 run function rlk:mboss/mv/turn {max:20}
execute if score #pt hr matches 23..31 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 31 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 2 run function rlk:boss/scarlet/p/a10/k/2
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/a10/k/4
execute if score #pt hr matches 5 run function rlk:boss/scarlet/p/a10/k/5
execute if score #pt hr matches 6 run function rlk:boss/scarlet/p/a10/k/6
execute if score #pt hr matches 7 run function rlk:boss/scarlet/p/a10/k/7
execute if score #pt hr matches 8 run function rlk:boss/scarlet/p/a10/k/8
execute if score #pt hr matches 9 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4385f,1.7865f,0.2234f],left_rotation:[-0.802f,0.1329f,-0.1941f,0.5491f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/a10/k/10
execute if score #pt hr matches 11 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4121f,1.822f,0.1868f],left_rotation:[-0.8035f,0.1345f,-0.1982f,0.5451f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 12 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3977f,1.8371f,0.1585f],left_rotation:[-0.805f,0.1353f,-0.2012f,0.5415f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 13 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3833f,1.8521f,0.1302f],left_rotation:[-0.8065f,0.136f,-0.2042f,0.5379f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/a10/k/14
execute if score #pt hr matches 15 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3321f,1.8768f,0.0607f],left_rotation:[-0.8133f,0.1368f,-0.2126f,0.5241f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 16 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3082f,1.8865f,0.0244f],left_rotation:[-0.8162f,0.137f,-0.2161f,0.518f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/a10/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/a10/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/a10/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/a10/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/a10/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/a10/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/a10/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/a10/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/a10/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/a10/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/a10/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/a10/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/a10/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/ai/tail
execute if score #pt hr matches 32 run scoreboard players set #done hr 1
