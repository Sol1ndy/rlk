# 패턴 15 북 5: 127틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t127] run data modify entity @s {} merge from entity @s data.a
execute if score #dtr rdm matches 3.. at @s rotated as @s rotated ~ 0 positioned ^-3.47 ^3.19 ^2.92 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute if score #dtr rdm matches 3.. at @s rotated as @s rotated ~ 0 positioned ^-3.47 ^3.19 ^2.92 run function rlk:boss/scarlet/fx/snd/parry_cue
