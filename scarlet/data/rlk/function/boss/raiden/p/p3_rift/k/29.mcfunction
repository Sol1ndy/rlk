# 패턴 35 소용돌이의 손: 29틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h2,limit=1] run function rlk:mboss/hz/disc {r:22,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_rift
execute at @e[type=minecraft:item_display,tag=rlk_rd_arm_h2,limit=1] rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t30] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t30] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t29] run data modify entity @s {} merge from entity @s data.a
