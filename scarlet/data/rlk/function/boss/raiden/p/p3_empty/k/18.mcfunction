# 패턴 33 칼과 빈손: 18틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t19] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t19] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t18] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^1.93 ^2.23 ^0.42 run function rlk:boss/raiden/fx/p/star_v
function rlk:boss/raiden/rig3/outline {c:15311103,t:8}
