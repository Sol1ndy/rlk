# cs1: the timeline at #sq 50 (@s = the body).
function rlk:boss/scarlet/fx/snd/land_grass
playsound minecraft:block.wool.hit hostile @a[tag=player] ~ ~ ~ 0.5 0.5 0.17
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
