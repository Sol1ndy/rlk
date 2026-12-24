# A3S 쌍월참: one pattern tick (#pt hr = 1..40); events in k/<t>.
execute if score #pt hr matches 1..13 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #pt hr matches 1..7 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 15..23 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 16..25 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #pt hr matches 26..29 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.375}
execute if score #pt hr matches 31..32 if score #pp hr matches 1 run function rlk:boss/scarlet/core/pp
execute if score #pt hr matches 31..39 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 39 run function rlk:boss/scarlet/ai/tail_step
execute if score #pt hr matches 1 if score #ph hr matches 7 at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:42}
execute if score #pt hr matches 3 run function rlk:boss/scarlet/p/a3s/k/3
execute if score #pt hr matches 4 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6214f,1.6288f,-0.1825f],left_rotation:[-0.7857f,-0.0905f,-0.1184f,0.6004f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 5 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6185f,1.6077f,-0.2044f],left_rotation:[-0.7892f,-0.088f,-0.1164f,0.5966f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 6 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6156f,1.5865f,-0.2263f],left_rotation:[-0.7927f,-0.0855f,-0.1144f,0.5927f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 7 run function rlk:boss/scarlet/p/a3s/k/7
execute if score #pt hr matches 8 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5962f,1.5536f,-0.2507f],left_rotation:[-0.8005f,-0.0781f,-0.1068f,0.5846f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 9 run function rlk:boss/scarlet/p/a3s/k/9
execute if score #pt hr matches 10 run function rlk:boss/scarlet/p/a3s/k/10
execute if score #pt hr matches 11 run function rlk:boss/scarlet/p/a3s/k/11
execute if score #pt hr matches 12 run function rlk:boss/scarlet/p/a3s/k/12
execute if score #pt hr matches 13 run function rlk:boss/scarlet/p/a3s/k/13
execute if score #pt hr matches 14 run function rlk:boss/scarlet/p/a3s/k/14
execute if score #pt hr matches 15 run function rlk:boss/scarlet/p/a3s/k/15
execute if score #pt hr matches 16 run function rlk:boss/scarlet/p/a3s/k/16
execute if score #pt hr matches 17 run function rlk:boss/scarlet/p/a3s/k/17
execute if score #pt hr matches 18 run function rlk:boss/scarlet/p/a3s/k/18
execute if score #pt hr matches 19 run function rlk:boss/scarlet/p/a3s/k/19
execute if score #pt hr matches 20 run function rlk:boss/scarlet/p/a3s/k/20
execute if score #pt hr matches 21 run function rlk:boss/scarlet/p/a3s/k/21
execute if score #pt hr matches 22 run function rlk:boss/scarlet/p/a3s/k/22
execute if score #pt hr matches 23 run function rlk:boss/scarlet/p/a3s/k/23
execute if score #pt hr matches 24 as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8671f,1.4031f,-0.6065f],left_rotation:[-0.8265f,0.2936f,-0.2046f,0.4346f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #pt hr matches 25 run function rlk:boss/scarlet/p/a3s/k/25
execute if score #pt hr matches 26 run function rlk:boss/scarlet/p/a3s/k/26
execute if score #pt hr matches 27 run function rlk:boss/scarlet/p/a3s/k/27
execute if score #pt hr matches 28 run function rlk:boss/scarlet/p/a3s/k/28
execute if score #pt hr matches 29 run function rlk:boss/scarlet/p/a3s/k/29
execute if score #pt hr matches 30 run function rlk:boss/scarlet/p/a3s/k/30
execute if score #pt hr matches 31 run function rlk:boss/scarlet/p/a3s/k/31
execute if score #pt hr matches 32 run function rlk:boss/scarlet/p/a3s/k/32
execute if score #pt hr matches 33 run function rlk:boss/scarlet/p/a3s/k/33
execute if score #pt hr matches 34 run function rlk:boss/scarlet/p/a3s/k/34
execute if score #pt hr matches 35 run function rlk:boss/scarlet/p/a3s/k/35
execute if score #pt hr matches 36 run function rlk:boss/scarlet/p/a3s/k/36
execute if score #pt hr matches 37 run function rlk:boss/scarlet/p/a3s/k/37
execute if score #pt hr matches 38 run function rlk:boss/scarlet/p/a3s/k/38
execute if score #pt hr matches 39 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_31]
execute if score #pt hr matches 40 run scoreboard players set #done hr 1
