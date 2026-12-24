# MX 자광 십자참: one pattern tick (#pt hr = 1..40); events in k/<t>.
execute if score #mx_pre hr matches 1.. run return run function rlk:boss/scarlet/p/mx/pre
execute if score #pt hr matches 1..8 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 17..21 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 29..30 if score #pp hr matches 1 run function rlk:boss/scarlet/core/pp
execute if score #pt hr matches 29..39 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 37..39 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/mx/k/4
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.851f,0.7182f,-0.3415f],left_rotation:[0.19f,-0.8047f,0.2779f,-0.489f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8542f,0.7165f,-0.3562f],left_rotation:[0.2003f,-0.8089f,0.274f,-0.48f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8574f,0.7149f,-0.3709f],left_rotation:[0.2105f,-0.8129f,0.2701f,-0.471f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8606f,0.7132f,-0.3856f],left_rotation:[0.2207f,-0.8168f,0.2661f,-0.4619f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/mx/k/9
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/mx/k/10
execute if score #pt hr matches 11 run function rlk:boss/scarlet/p/mx/k/11
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/mx/k/12
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/mx/k/13
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/mx/k/14
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/mx/k/15
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/mx/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/mx/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/mx/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/mx/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/mx/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/mx/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/mx/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/mx/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/mx/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/mx/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/mx/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/mx/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/mx/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/mx/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/mx/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/mx/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/mx/k/32
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/mx/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/mx/k/34
execute if score #pt hr matches 35 run function rlk:boss/scarlet/p/mx/k/35
execute if score #pt hr matches 36 run function rlk:boss/scarlet/p/mx/k/36
execute if score #pt hr matches 37 run function rlk:boss/scarlet/p/mx/k/37
execute if score #pt hr matches 38 run function rlk:boss/scarlet/p/mx/k/38
execute if score #pt hr matches 39 run function rlk:boss/scarlet/p/mx/k/39
execute if score #pt hr matches 40 run function rlk:boss/scarlet/p/mx/k/40
execute if score #pt hr matches 41 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_27]
execute if score #pt hr matches 42 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_28]
execute if score #pt hr matches 43 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_29]
execute if score #pt hr matches 44 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_30]
