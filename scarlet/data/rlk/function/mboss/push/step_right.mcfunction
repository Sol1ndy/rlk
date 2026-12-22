# @s = the anchor: one 0.1-b step of the body's walker (push/move) toward the right exit, while #pN steps are left.
execute unless score #pN mb matches 1.. run return 0
scoreboard players remove #pN mb 1
scoreboard players set #pkbBlocked tmp 0
execute at 524c4b50-4d52-4947-8000-000000000030 rotated as @s rotated ~ 0 positioned ^-0.1 ^ ^ run function rlk:player/knockback/check
execute if score #pkbBlocked tmp matches 1 run return 0
execute at 524c4b50-4d52-4947-8000-000000000030 rotated as @s rotated ~ 0 positioned ^-0.1 ^ ^ run tp 524c4b50-4d52-4947-8000-000000000030 ~ ~ ~
function rlk:mboss/push/step_right
