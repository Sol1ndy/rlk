# 패턴 13 북 3: 71틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t71] run data modify entity @s {} merge from entity @s data.a
execute if score #dtr rdm matches 3.. at @s rotated as @s rotated ~ 0 positioned ^2.9 ^3.41 ^1.79 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute if score #dtr rdm matches 3.. at @s rotated as @s rotated ~ 0 positioned ^2.9 ^3.41 ^1.79 run function rlk:boss/scarlet/fx/snd/parry_cue
