# A13 pattern tick 163.
function rlk:boss/scarlet/g/cut/lock {s:170}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^-0.136 ^2.962 ^-0.176 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute unless function rlk:boss/scarlet/g/st/ok run function rlk:boss/scarlet/g/st/side
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run tp @s ~ ~ ~ ~ 0
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run function rlk:mboss/mv/glide {t:3}
