execute if entity @e[type=minecraft:marker,tag=rlk_dth_k1,distance=..0.46,limit=1] run return run scoreboard players set #dthRay tmp 1
execute if entity @e[type=minecraft:marker,tag=rlk_dth_k2,distance=..0.46,limit=1] run return run scoreboard players set #dthRay tmp 2
scoreboard players add #dthRayN tmp 1
execute if score #dthRayN tmp matches 17.. run return 0
execute positioned ^ ^ ^0.2 run function rlk:player/death/ray
