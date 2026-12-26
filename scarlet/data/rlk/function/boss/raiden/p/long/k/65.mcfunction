# 패턴 3 길어지는 찌르기: 65틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:39,w:20,tell:1,dmg:56}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/long
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t66] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t66] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t65] run data modify entity @s {} merge from entity @s data.a
