# A1 회전 반월참: one pattern tick (#pt hr = 1..24); events in k/<t>.
execute if score #pt hr matches 1..3 run function rlk:mboss/mv/turn {max:60}
execute if score #pt hr matches 4..7 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 15..16 if score #pp hr matches 1 run function rlk:boss/scarlet/core/pp
execute if score #pt hr matches 15..23 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 23 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 3 run function rlk:boss/scarlet/p/a1/k/3
execute if score #pt hr matches 4 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.499f,1.1149f,0.1223f],left_rotation:[-0.6876f,-0.5377f,0.1651f,0.4592f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5264f,1.1008f,0.1102f],left_rotation:[-0.691f,-0.539f,0.1499f,0.4576f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5502f,1.0885f,0.1016f],left_rotation:[-0.693f,-0.5397f,0.1407f,0.4568f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 run function rlk:boss/scarlet/p/a1/k/7
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5657f,1.0432f,0.0571f],left_rotation:[-0.6945f,-0.5473f,0.1331f,0.4477f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/a1/k/9
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/a1/k/10
execute if score #pt hr matches 11 run function rlk:boss/scarlet/p/a1/k/11
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/a1/k/12
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/a1/k/13
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/a1/k/14
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/a1/k/15
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/a1/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/a1/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/a1/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/a1/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/a1/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/a1/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/a1/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/a1/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/a1/k/24
