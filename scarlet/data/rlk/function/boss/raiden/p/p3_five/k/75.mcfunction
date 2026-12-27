# 패턴 44 오프닝의 검기: 75틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzNoParry mb 0
scoreboard players set #hzStr mb 1
execute as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] if score #mbLs mb matches -5300..5300 at @e[tag=rlk_body,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:50,tell:1,dmg:130}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_five
function rlk:mboss/opts_reset
