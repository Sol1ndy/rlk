# 패턴 33 칼과 빈손: 44틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t45] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t45] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t44] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-2.11 ^2.64 ^0.46 run function rlk:boss/raiden/fx/p/star_v
function rlk:boss/raiden/rig3/outline {c:15311103,t:8}
