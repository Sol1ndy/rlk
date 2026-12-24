# ending: the timeline at #sq 578 (@s = the body).
execute as @e[type=minecraft:item_display,tag=rlk_cine_weapon] run data merge entity @s {view_range:0f}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^2 ^0.05 run particle minecraft:end_rod ~ ~ ~ 0.35 1 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^2.1 ^0.054 run particle minecraft:end_rod ~ ~ ~ -0.35 1.5 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^2.2 ^0.058 run particle minecraft:end_rod ~ ~ ~ 0.35 2 -0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^2.3 ^0.062 run particle minecraft:end_rod ~ ~ ~ -0.35 1 -0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^2.4 ^0.065 run particle minecraft:end_rod ~ ~ ~ 0.35 1.5 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^2.5 ^0.069 run particle minecraft:end_rod ~ ~ ~ -0.35 2 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^2.6 ^0.073 run particle minecraft:end_rod ~ ~ ~ 0.35 1 -0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^2.7 ^0.077 run particle minecraft:end_rod ~ ~ ~ -0.35 1.5 -0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^2.8 ^0.081 run particle minecraft:end_rod ~ ~ ~ 0.35 2 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^2.9 ^0.085 run particle minecraft:end_rod ~ ~ ~ -0.35 1 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^3 ^0.088 run particle minecraft:end_rod ~ ~ ~ 0.35 1.5 -0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^3.1 ^0.092 run particle minecraft:end_rod ~ ~ ~ -0.35 2 -0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.26 ^3.2 ^0.096 run particle minecraft:end_rod ~ ~ ~ 0.35 1 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.14 ^3.3 ^0.1 run particle minecraft:end_rod ~ ~ ~ -0.35 1.5 0.2 0.05 0 force
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.2 ^2 ^0.05 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.5 1.4 0.17
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-0.2 ^2 ^0.05 run playsound minecraft:item.trident.return hostile @a[tag=player] ~ ~ ~ 0.3 1.5 0.1
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:fade_star
