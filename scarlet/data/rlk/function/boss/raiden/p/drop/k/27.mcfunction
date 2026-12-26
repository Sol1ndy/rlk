# 패턴 6 머리 위에서 내려꽂기: 27틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t28] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t28] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t27] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 0
scoreboard players set #hzStr mb 1
execute at @s rotated as @s rotated ~ 0 positioned ^-0.68 ^0 ^0.99 positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:30,tell:1,dmg:65}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/drop
