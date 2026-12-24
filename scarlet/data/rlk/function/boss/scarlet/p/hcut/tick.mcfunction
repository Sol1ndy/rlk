# HCUT 황광 섬월: one pattern tick (#pt hr = 1..38); events in k/<t>.
execute if score #pt hr matches 1..18 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 10..19 if score @s mhpC < #hcut_hp hr run function rlk:boss/scarlet/p/hcut/hurt
execute if score #pt hr matches 27..37 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 35..37 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 2 run function rlk:boss/scarlet/p/hcut/k/2
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/hcut/k/4
execute if score #pt hr matches 5 run function rlk:boss/scarlet/p/hcut/k/5
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5107f,0.5774f,-0.1402f],left_rotation:[-0.5928f,0.6357f,-0.3854f,0.3096f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.514f,0.597f,-0.1427f],left_rotation:[-0.5961f,0.6331f,-0.3804f,0.315f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 run function rlk:boss/scarlet/p/hcut/k/8
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/hcut/k/9
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/hcut/k/10
execute if score #pt hr matches 12 run function rlk:view/post/fov {v:0.165}
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/hcut/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/hcut/k/19
execute if score #pt hr matches 20 as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb19] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4821f,0.5007f,-0.2563f],left_rotation:[-0.6076f,0.6545f,-0.3615f,0.2678f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/hcut/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/hcut/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/hcut/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/hcut/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/hcut/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/hcut/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/hcut/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/hcut/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/hcut/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/hcut/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/hcut/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/hcut/k/32
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/hcut/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/hcut/k/34
execute if score #pt hr matches 35 run function rlk:boss/scarlet/p/hcut/k/35
execute if score #pt hr matches 38 run scoreboard players set #done hr 1
