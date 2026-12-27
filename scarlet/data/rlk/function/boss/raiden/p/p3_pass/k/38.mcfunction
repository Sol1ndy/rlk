# 패턴 31 다섯 손으로 다섯 번: 38틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t39] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t39] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t38] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^1.41 ^2.5 ^2.04 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^1.41 ^2.5 ^2.04 run function rlk:boss/scarlet/fx/snd/parry_cue
