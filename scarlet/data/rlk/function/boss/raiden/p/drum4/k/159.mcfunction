# 패턴 14 북 4: 159틱
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:14,tell:1,dmg:34}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/core/hz/drum4
function rlk:boss/raiden/rig2/volt/v_r/off
