# A4 월하 낙참 · 공중 원륜: one pattern tick (#pt hr = 1..46); events in k/<t>.
execute if score #pt hr matches 1 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 6..11 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 21..26 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 35..45 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 43..45 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 2 run function rlk:boss/scarlet/p/a4/k/2
execute if score #pt hr matches 3 run function rlk:boss/scarlet/p/a4/k/3
execute if score #pt hr matches 4 run function rlk:boss/scarlet/p/a4/k/4
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5797f,1.9651f,-0.3203f],left_rotation:[-0.7757f,0.2298f,-0.1669f,0.5636f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 run function rlk:boss/scarlet/p/a4/k/6
execute if score #pt hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5344f,1.9084f,-0.5065f],left_rotation:[-0.8548f,0.2613f,-0.1311f,0.4288f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5195f,1.9248f,-0.5445f],left_rotation:[-0.8585f,0.2625f,-0.1288f,0.4214f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5047f,1.9412f,-0.5824f],left_rotation:[-0.8621f,0.2636f,-0.1265f,0.4139f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/a4/k/10
execute if score #pt hr matches 11 run function rlk:boss/scarlet/p/a4/k/11
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/a4/k/12
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/a4/k/13
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/a4/k/14
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/a4/k/15
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/a4/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/a4/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/a4/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/a4/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/a4/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/a4/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/a4/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/a4/k/23
execute if score #pt hr matches 24 run function rlk:boss/scarlet/p/a4/k/24
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/a4/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/a4/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/a4/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/a4/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/a4/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/a4/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/a4/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/a4/k/32
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/a4/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/a4/k/34
execute if score #pt hr matches 35 run function rlk:boss/scarlet/p/a4/k/35
execute if score #pt hr matches 36 run function rlk:boss/scarlet/p/a4/k/36
execute if score #pt hr matches 37 run function rlk:boss/scarlet/p/a4/k/37
execute if score #pt hr matches 38 run function rlk:boss/scarlet/p/a4/k/38
execute if score #pt hr matches 39 run function rlk:boss/scarlet/p/a4/k/39
execute if score #pt hr matches 40 run function rlk:boss/scarlet/p/a4/k/40
execute if score #pt hr matches 41 run function rlk:boss/scarlet/p/a4/k/41
execute if score #pt hr matches 42 run function rlk:boss/scarlet/p/a4/k/42
execute if score #pt hr matches 43 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_35]
execute if score #pt hr matches 46 run scoreboard players set #done hr 1
