# last: the timeline at #sq 35 (@s = the body).
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] 887.922 201.000 13.140 102.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_1,limit=1] 887.546 201.000 11.109 57.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] 886.752 201.000 14.844 147.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_3,limit=1] 885.843 201.000 9.938 12.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_4,limit=1] 884.720 201.000 15.220 -168.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_5,limit=1] 883.811 201.000 10.315 -33.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] 883.017 201.000 14.050 -123.0 0
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_7,limit=1] 882.640 201.000 12.018 -78.0 0
function rlk:mboss/mv/stop
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^8.05 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~ 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
