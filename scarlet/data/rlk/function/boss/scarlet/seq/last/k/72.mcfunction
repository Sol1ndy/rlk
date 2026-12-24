# last: the timeline at #sq 72 (@s = the body).
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~45 0
function rlk:view/moon/set {x:926.89d,y:212.84d,z:-14.74d,s:1.264}
execute positioned 926.89 212.84 -14.74 rotated 12.00 4.40 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 926.89 212.84 -14.74 rotated 12.00 4.40 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.41 ^0.99 ^2.35 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 0.6 0.8 0.2
