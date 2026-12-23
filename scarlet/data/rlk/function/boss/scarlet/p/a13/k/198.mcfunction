# A13 pattern tick 198.
function rlk:boss/scarlet/g/cut/lock {s:205}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^-0.137 ^2.992 ^-0.174 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute unless function rlk:boss/scarlet/g/st/ok run function rlk:boss/scarlet/g/st/side
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run tp @s ~ ~ ~ ~ 0
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run function rlk:mboss/mv/glide {t:3}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_190]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_191] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
