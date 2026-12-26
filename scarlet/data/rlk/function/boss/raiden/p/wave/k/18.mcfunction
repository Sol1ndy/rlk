# 패턴 8 바닥을 달리는 번개: 18틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t19] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t19] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t18] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^1.79 ^3.16 ^0.65 run function rlk:boss/raiden/fx/p/star_v
function rlk:boss/raiden/rig/outline {c:15311103,t:8}
