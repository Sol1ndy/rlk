# 패턴 43 엇박 두 번 (이르게): 15틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t16] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t16] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t15] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^2.61 ^1.44 ^1.09 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^2.61 ^1.44 ^1.09 run function rlk:boss/scarlet/fx/snd/parry_cue
execute at @s rotated as @s rotated ~ 0 positioned ^-0.36 ^1.54 ^0.57 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^-0.36 ^1.54 ^0.57 run function rlk:boss/raiden/fx/snd/p3/pass
