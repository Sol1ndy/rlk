# @s = 창, 맞을 자리의 바닥
tag @s add rlk_rd_pw
execute if score #ph rdm matches 4 run return run function rlk:boss/raiden/proj/spear/strike
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzKBDir mb 1
scoreboard players set #hzNoParry mb 0
function rlk:mboss/hz/disc {r:6,tell:1,dmg:34}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/raiden/proj/hz/cast
