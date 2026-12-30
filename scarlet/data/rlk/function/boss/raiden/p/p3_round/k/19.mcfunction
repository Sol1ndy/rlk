# 패턴 56 등을 맞대고: 19틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_rd_tv_h1,limit=1] rotated ~180 0 run function rlk:mboss/hz/disc {r:22,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_round
function rlk:mboss/opts_reset
