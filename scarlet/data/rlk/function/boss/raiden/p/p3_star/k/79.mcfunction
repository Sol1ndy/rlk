# 패턴 45 다섯 줄의 별: 79틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
execute at @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] rotated as @s rotated ~ 0 run function rlk:mboss/hz/disc {r:45,tell:1,dmg:58}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_star
