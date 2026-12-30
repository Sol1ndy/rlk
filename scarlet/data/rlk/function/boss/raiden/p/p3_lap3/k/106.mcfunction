# 패턴 53 시계 3바퀴: 106틱
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~98.3 0 positioned ^ ^ ^2.95 positioned ~ 204.001 ~ rotated ~90 0 run tp @e[type=minecraft:item_display,tag=rlk_rd_lt] ~ ~ ~ ~ ~
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_rd_ring,limit=1] rotated ~255 0 run function rlk:mboss/hz/disc {r:26,tell:1,dmg:38}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/p3_lap3
function rlk:mboss/opts_reset
