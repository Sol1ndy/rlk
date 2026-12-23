# @s = the body in a leap whose end (the marker rlk_hr_bxn) is inside 1.6 b of the avatar's floor point (rlk_hr_bxa): the end pulled out.
execute at @e[type=minecraft:marker,tag=rlk_hr_bxa,limit=1] facing entity @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] feet rotated ~ 0 positioned ^ ^ ^1.7 if function rlk:mboss/mv/ok run tp @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] ~ ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] if entity @e[type=minecraft:marker,tag=rlk_hr_bxa,distance=..1.6] run return 0
execute store result score @s mbMvX1 run data get entity @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] Pos[0] 1000
execute store result score @s mbMvZ1 run data get entity @e[type=minecraft:marker,tag=rlk_hr_bxn,limit=1] Pos[2] 1000
