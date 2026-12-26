# 패턴 3 연속 찌르기: 18틱
execute at @s rotated as @s rotated ~ 0 positioned ^0.13 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t19] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t19] rdm 7
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:41,w:18,tell:1,dmg:27}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/stab
