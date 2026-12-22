# Refresh the walker's position for every substep; only the marker rlk_plkb supplies yaw. (player/shift/on: the walker
# takes the steps, the body is written once at the end of the tick.)
scoreboard players set #pkbBlocked tmp 0
execute at 524c4b50-4d52-4947-8000-000000000030 rotated as @s rotated ~ 0 positioned ^ ^ ^0.1 run function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 1 run return 0
execute at 524c4b50-4d52-4947-8000-000000000030 rotated as @s rotated ~ 0 positioned ^ ^ ^0.1 run tp 524c4b50-4d52-4947-8000-000000000030 ~ ~ ~
scoreboard players remove #pkbSteps tmp 1
execute if score #pkbSteps tmp matches 1.. run function rlk:player/knockback/step
