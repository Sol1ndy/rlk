# intro: the timeline at #sq 240 (@s = the body).
function rlk:boss/scarlet/seq/intro/m/set_240
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^0 run function rlk:boss/scarlet/fx/snd/grass_step
playsound minecraft:block.amethyst_block.resonate hostile @a[tag=player] ~ ~ ~ 0.3 0.5 0.1
