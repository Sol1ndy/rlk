# 패턴 35 소용돌이의 손: 53틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
execute at @e[type=minecraft:marker,tag=rlk_rd_rf_h4r,limit=1] run function rlk:mboss/hz/disc {r:26,tell:1,dmg:58}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_rift
